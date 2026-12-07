"""Ground truth for every eligible pair in dataset v2, from two independent checks.

usage:  python -I build_ground_truth.py <dataset v2 folder>

Check 1 (Z3): the thesis verifier, pcproof.verify.audit in exhaustive mode, run
unchanged from the thesis repository (read-only). A pair is SAT when some single
request makes both rules apply (a conflict), UNSAT when no request does.

Check 2 (enumeration): this script's own evaluator, which does not use pcproof.
For each pair it tries every combination of values of the attributes the two rules
mention (finite domains as built by the thesis importer) and asks whether both
rules apply. It also replays each Z3 witness. The pair is AGREE when both checks
give the same verdict and every SAT witness makes both rules apply.

Parts:
  v1        part1_v1_frozen/cross_source_corpus.xml (thesis corpus, 7 sources)
  E4_literal / E4_bridged  part2_regulatory_extension/E4_privacylfp/*.xml (glba_privacylfp.xml and
            the hipaa_164_*.xml files)
            (HIPAA vs GLBA, transcribed from PrivacyLFP, CMU-CyLab-10-007), without and with
            one cross-law assumption (see bridge() below)

Pairs whose grid has more than MAX_GRID requests (only in E4) are decided by an exact
pruned search over the same domains instead of listing every request; the
enumeration_method column says which was used.

Inputs are the frozen copies inside the dataset folder, never the repository.
"""
import collections
import copy
import csv
import itertools
import json
import os
import sys
from pathlib import Path

sys.dont_write_bytecode = True   # leave the thesis repository and the external study untouched (no __pycache__)
DS = Path(sys.argv[1]).resolve()
EVID = DS.parent                                   # 3_Research_Code_and_Evidence
REPO = EVID / 'GitHub_Push_2026-11-21/smt-access-control-conflicts'
EXT = EVID / 'External_Dataset_Study_2026-09'
DEPS = EXT / 'experiments/new_datasets/runtime/python_packages'
os.environ['Z3_LIBRARY'] = str(DEPS / 'z3/lib/libz3.dll')
if os.name == 'nt':
    os.add_dll_directory(str(DEPS / 'z3/lib'))
OUT = DS / 'ground_truth'
OUT.mkdir(exist_ok=True)
MAX_GRID = 2_000_000


# ---------- independent evaluator (no pcproof code) ----------
def holds(e, r):
    if e is True or e is False:
        return e
    op = e['op']
    if op == 'and':
        return all(holds(x, r) for x in e['args'])
    if op == 'or':
        return any(holds(x, r) for x in e['args'])
    if op == 'not':
        return not holds(e['arg'], r)
    a, b = r[e['attr']], e['value']
    return {'eq': a == b, 'ne': a != b, 'lt': a < b, 'le': a <= b, 'gt': a > b, 'ge': a >= b}[op]


def attrs_of(e, acc):
    if isinstance(e, dict):
        if 'attr' in e:
            acc.add(e['attr'])
        for x in e.get('args', []):
            attrs_of(x, acc)
        if 'arg' in e:
            attrs_of(e['arg'], acc)
    return acc


def in_order(e, acc):
    if isinstance(e, dict):
        if 'attr' in e and e['attr'] not in acc:
            acc.append(e['attr'])
        for x in e.get('args', []):
            in_order(x, acc)
        if 'arg' in e:
            in_order(e['arg'], acc)
    return acc


def values(dom):
    if dom.get('type') in ('enum', 'bool'):
        return list(dom['values']) if 'values' in dom else [True, False]
    lo = dom.get('min', dom.get('lo'))
    hi = dom.get('max', dom.get('hi'))
    return list(range(int(lo), int(hi) + 1))


def peval(e, r):
    """Three-valued evaluation under a partial request r: True, False, or None (not yet known)."""
    if e is True or e is False:
        return e
    op = e['op']
    if op in ('and', 'or'):
        vals = [peval(x, r) for x in e['args']]
        if op == 'and':
            return False if False in vals else (True if all(v is True for v in vals) else None)
        return True if True in vals else (False if all(v is False for v in vals) else None)
    if op == 'not':
        v = peval(e['arg'], r)
        return None if v is None else not v
    return holds(e, r) if e['attr'] in r else None


def search(conds, names, domains):
    """Exact depth-first search over the same finite domains as the enumeration. A branch is
    cut only when some condition is already False whatever the unassigned attributes are, so
    no request is skipped that could make every condition true."""
    r = {}

    def go(i):
        vals = [peval(c, r) for c in conds]
        if False in vals:
            return False
        if all(v is True for v in vals):
            return True
        for v in values(domains[names[i]]):
            r[names[i]] = v
            if go(i + 1):
                return True
            del r[names[i]]
        return False
    return go(0)


def enumerate_pair(c1, c2, domains, validity=True):
    """Returns (verdict, grid size, method). Grids up to MAX_GRID are listed one request at a
    time; larger grids are decided by the exact pruned search above."""
    names = sorted(attrs_of(c1, set()) | attrs_of(c2, set()) | attrs_of(validity, set()))
    axes = [values(domains[n]) for n in names]
    size = 1
    for a in axes:
        size *= len(a)
    if size > MAX_GRID:
        # assign attributes in the order they first appear in the conditions, so that
        # conditions become decided (and branches cut) early; the order does not affect
        # which requests exist, only how fast they are ruled out
        order = []
        for e in (c1, c2, validity):
            in_order(e, order)
        return ('SAT' if search([validity, c1, c2], order, domains) else 'UNSAT'), size, 'pruned-search'
    for combo in itertools.product(*axes):
        r = dict(zip(names, combo))
        if holds(validity, r) and holds(c1, r) and holds(c2, r):
            return 'SAT', size, 'full-enumeration'
    return 'UNSAT', size, 'full-enumeration'


def check(name, model, report, extra=lambda pair: {}, method_column=False):
    rules = {r['id']: r for r in model['rules']}
    validity = model.get('validity', True)
    rows, tally = [], collections.Counter()
    for x in report['results']:
        a, b = (rules[i] for i in x['pair'])
        permit, deny = (a, b) if a['effect'] == 'Permit' else (b, a)
        enum, grid, method = enumerate_pair(permit['condition'], deny['condition'], model['attributes'], validity)
        wit = x.get('witness') or {}
        replay = ''
        if x['status'] == 'SAT':
            ok = holds(validity, wit) and holds(permit['condition'], wit) and holds(deny['condition'], wit)
            replay = 'BOTH_APPLY' if ok else 'WITNESS_FAILS'
        agree = (x['status'] == enum) and replay in ('', 'BOTH_APPLY')
        tally[(x['status'], enum, agree)] += 1
        row = dict(part=name, permit_rule=permit['id'], permit_source=permit['source'], deny_rule=deny['id'],
                   deny_source=deny['source'], z3_verdict=x['status'], enumeration_verdict=enum,
                   grid_size=grid, witness_replay=replay, agree='AGREE' if agree else 'DISAGREE',
                   witness=json.dumps(wit, sort_keys=True), **extra(x['pair']))
        if method_column:
            row['enumeration_method'] = method
        rows.append(row)
    return rows, {'eligible_pairs': report['eligible_pairs'], 'checked_pairs': report['checked_pairs'],
                  'z3': dict(collections.Counter(x['status'] for x in report['results'])),
                  'enumeration_vs_z3': {'%s/%s/%s' % k: v for k, v in sorted(tally.items())},
                  'all_agree': all(r['agree'] == 'AGREE' for r in rows)}


def write(rows, path):
    with open(path, 'w', newline='', encoding='utf-8') as fh:
        w = csv.DictWriter(fh, fieldnames=list(rows[0].keys()))
        w.writeheader()
        w.writerows(rows)


summary = {}

# ---------- part 1: the thesis corpus, with the final thesis code ----------
sys.path.insert(0, str(REPO / 'src'))
from pcproof.model import normalize            # noqa: E402
from pcproof.verify import audit               # noqa: E402
from research import xacml                     # noqa: E402

def import_xacml(path, source_meta):
    """Import one XACML PolicySet with the thesis importer; one source per Policy.
    Returns the raw (not yet normalized) CPM model."""
    imp = xacml.parse_file(str(path), 'corpus')
    short = {h: d['AttributeId'].rsplit(':', 1)[-1].replace('-', '_') for h, d in imp['attributes'].items()}
    sources, rules = {}, []
    for raw in imp['raw_rules']:
        _, _, policy, rule_id = raw['id'].split('/')
        sources.setdefault(policy, source_meta(policy))
        rules.append({'id': rule_id, 'source': policy, 'effect': raw['effect'],
                      'condition': xacml.remap_expr(raw['local_condition'], short)})
    return {'schema_version': 'cpm-1', 'attributes': {short[h]: d for h, d in imp['domains'].items()},
            'sources': sources, 'rules': rules, 'precedence': [], 'invariants': []}


def cpm_from_xacml(path, source_meta):
    raw_model = import_xacml(path, source_meta)
    return normalize(raw_model), raw_model['rules'], raw_model['sources']


v1, rules, sources = cpm_from_xacml(
    DS / 'part1_v1_frozen/cross_source_corpus.xml',
    lambda policy: {'kind': 'internal', 'citation': 'cross_source_corpus.xml Policy ' + policy,
                    'mapping_status': 'author-written clause translation; see regulatory_mapping.md'})
rep = audit(v1, 'exhaustive', 10000)
# Planted ground truth: the seven ungoverned conflicts of regulatory_mapping.md (families F1-F7).
# Every other eligible pair is expected not to overlap (the corpus plants no other conflict).
PLANTED = {
    frozenset({'GDPR-17-erase-ungoverned', 'AMLD-40-retain-txn'}): 'F1',
    frozenset({'PCI-8-3-9-rotate-password', 'NIST-63B-no-forced-rotation'}): 'F2',
    frozenset({'PCI-10-2-log-access', 'GDPR-5c-minimisation'}): 'F3',
    frozenset({'GDPR-15-subject-access-ungoverned', 'AMLD-39-tipping-off'}): 'F4',
    frozenset({'AMLD-investigator-full-pan', 'PCI-3-3-mask-pan'}): 'F5',
    frozenset({'GDPR-5e-storage-purge', 'SOX-802-retain-audit'}): 'F6',
    frozenset({'DORA-19-report-incident', 'GDPR-6-restrict-transfer-ungoverned'}): 'F7',
}


def fam(pair):
    f = PLANTED.get(frozenset(pair), '')
    return {'note': ('planted ' + f) if f else '', 'expected_by_design': 'SAT' if f else 'UNSAT'}


rows1, summary['v1'] = check('v1', v1, rep, fam)
summary['v1']['matches_design'] = sum(r['z3_verdict'] == r['expected_by_design'] for r in rows1)
summary['v1']['planted_found'] = sorted(r['note'] for r in rows1 if r['note'] and r['z3_verdict'] == 'SAT')
summary['v1'].update(rules=len(rules), sources=len(sources), label=rep['label'],
                     domains={k: (v.get('type'), len(values(v))) for k, v in v1['attributes'].items()})
write(rows1, OUT / 'v1_pairs.csv')
json.dump(v1, open(OUT / 'v1_model_cpm.json', 'w', encoding='utf-8'), indent=1)

# ---------- part 2, family E4: HIPAA vs GLBA transcribed from PrivacyLFP (option B) ----------
# The XACML is generated by scripts/make_e4_xacml.py from the formulas of DeYoung, Garg,
# Kaynar, Datta, CMU-CyLab-10-007 (2010). See part2_regulatory_extension/E4_privacylfp/TRANSCRIPTION.md.
E4_DIR = DS / 'part2_regulatory_extension/E4_privacylfp'
E4_CITE = {
    'HIPAA': '45 CFR 164.502, 164.506, 164.510, 164.512, 164.514(e)-(f) positive norms as formalized in CMU-CyLab-10-007 (PrivacyLFP)',
    'GLBA': '15 U.S.C. 6802(a), (b), (d), (e) as formalized in CMU-CyLab-10-007 (PrivacyLFP)',
}


def e4_meta(policy):
    return {'kind': 'regulation', 'citation': E4_CITE[policy],
            'mapping_status': 'transcribed from a published formalization; see TRANSCRIPTION.md'}


ORACLE_E5 = 'oracle_specifically_permitted_or_required_by_law'


def bridge(permit_condition):
    # Cross-law assumption (ours, for the legal reviewer): a disclosure that a HIPAA norm
    # permits counts as "specifically permitted ... under other provisions of law" in the
    # sense of GLBA 6802(e)(5). PrivacyLFP leaves that predicate to an oracle.
    # For one pair (P, D) the full bridge "not(P or other HIPAA permits) or oracle" and this
    # one "not P or oracle" allow the same requests in which P holds, so the verdict is the same.
    return {'op': 'or', 'args': [{'op': 'not', 'arg': permit_condition},
                                 {'op': 'eq', 'attr': ORACLE_E5, 'value': True}]}


GOVERNED_BY_E5 = {'GLBA-6802ae-notice-governed', 'GLBA-6802be-opt-out-governed'}


def e4_expected(variant):
    # Our analysis, written before the run (nothing is planted). Without the bridge, no HIPAA
    # predicate touches a GLBA predicate, so every pair overlaps. With the bridge, the two
    # governed denies that use the authors' e5 (an OR of its parts) no longer apply to any
    # HIPAA-permitted request; the strict-e5 variant still does (the RFPA oracle can be false).
    # Rechecked before the run for the 58-rule HIPAA table (27 Nov 2026): every HIPAA permit is
    # satisfiable on its own, and the only predicate the two laws share is
    # activerole(p2, attorney(p1)) (164.502(j)(1) and 6802(e)(4)); 164.502(j)(1) has two other
    # branches, so that link cannot make a pair UNSAT. The expectation above is unchanged.
    def f(pair):
        deny = next(i for i in pair if i.startswith('GLBA'))
        exp = 'UNSAT' if variant == 'bridged' and deny in GOVERNED_BY_E5 else 'SAT'
        note = 'no cross-law assumption' if variant == 'literal' else 'assumes HIPAA permission => 6802(e)(5) oracle true'
        return {'note': note, 'expected_by_design': exp}
    return f


# The thesis verifier accepts at most 64 attributes per model, and the whole E4 model has more.
# So each eligible pair (one HIPAA Permit, one GLBA Deny) is checked in its own model holding
# just those two rules and the attributes they (and the bridge) use. The verifier is unchanged.
# several files (the importer also accepts at most 64 attributes per file); merge them
e4_raw = {'attributes': {}, 'sources': {}, 'rules': []}
for e4_file in sorted(E4_DIR.glob('*.xml')):
    part_raw = import_xacml(e4_file, e4_meta)
    for a, dom in part_raw['attributes'].items():
        assert e4_raw['attributes'].setdefault(a, dom) == dom, 'domain clash on ' + a
    e4_raw['sources'].update(part_raw['sources'])
    e4_raw['rules'] += part_raw['rules']
e4_rules = e4_raw['rules']
rows4, e4_models = [], {}
for variant in ('literal', 'bridged'):
    part = 'E4_' + variant
    rows, labels = [], collections.Counter()
    for P in [r for r in e4_rules if r['effect'] == 'Permit']:
        for D in [r for r in e4_rules if r['effect'] == 'Deny' and r['source'] != P['source']]:
            val = bridge(P['condition']) if variant == 'bridged' else True
            used = attrs_of(P['condition'], set()) | attrs_of(D['condition'], set()) | attrs_of(val, set())
            pair_model = normalize({'schema_version': 'cpm-1',
                                    'attributes': {a: e4_raw['attributes'][a] for a in sorted(used)},
                                    'sources': {s: e4_raw['sources'][s] for s in (P['source'], D['source'])},
                                    'rules': copy.deepcopy([P, D]), 'validity': val, 'precedence': [], 'invariants': []})
            rep = audit(pair_model, 'exhaustive', 10000)
            assert rep['eligible_pairs'] == 1 and rep['checked_pairs'] == 1, (P['id'], D['id'], rep['label'])
            labels[rep['label']] += 1
            r1, _ = check(part, pair_model, rep, e4_expected(variant), method_column=True)
            r1[0]['attributes_in_pair'] = len(used)
            rows += r1
            e4_models['%s %s vs %s' % (variant, P['id'], D['id'])] = pair_model
    summary[part] = {
        'eligible_pairs': len(rows), 'checked_pairs': len(rows),
        'z3': dict(collections.Counter(r['z3_verdict'] for r in rows)),
        'enumeration_vs_z3': {'%s/%s/%s' % k: v for k, v in sorted(collections.Counter(
            (r['z3_verdict'], r['enumeration_verdict'], r['agree'] == 'AGREE') for r in rows).items())},
        'all_agree': all(r['agree'] == 'AGREE' for r in rows),
        'matches_design': sum(r['z3_verdict'] == r['expected_by_design'] for r in rows),
        'rules': len(e4_rules), 'sources': len(e4_raw['sources']),
        'attributes_whole_family': len(e4_raw['attributes']),
        'max_attributes_in_a_pair': max(r['attributes_in_pair'] for r in rows),
        'verifier_labels_per_pair_model': dict(labels),
        'enumeration_methods': dict(collections.Counter(r['enumeration_method'] for r in rows))}
    rows4 += rows
write(rows4, OUT / 'E4_privacylfp_pairs.csv')
json.dump(e4_models, open(OUT / 'E4_privacylfp_pair_models_cpm.json', 'w', encoding='utf-8'), indent=1)

json.dump(summary, open(OUT / 'summary.json', 'w', encoding='utf-8'), indent=1)
print(json.dumps(summary, indent=1))
