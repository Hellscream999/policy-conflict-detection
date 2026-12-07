"""Stage 2 (sound pruning) on every main dataset of thesis Table 3.1, with repeated timing.

usage: python -I -B run_stage2.py <Full thesis folder> [repetitions]

Stage 2 = necessary-equality filter (pcproof.verify.can_skip_exact, Proposition 4.3, unchanged)
          OR logical prefilter (Validity_Aware_Screening_Experiment_2026-12-02/validity_screen.py, unchanged):
          a pair is set aside only if one of them proves that no valid request satisfies both rules.
Stage 3 = the thesis verifier (pcproof.verify.Verifier.pair, unchanged), on every pair Stage 2 keeps.

Part 1 (labels): every eligible pair of every model is checked with Z3; the script asserts that Stage 2
never sets aside a SAT pair and compares the Z3 verdicts with the archived labels.
Part 2 (timing): for each dataset, R repetitions of mode A (Z3 on all eligible pairs) and mode B
(Stage 2, then Z3 on the kept pairs), in alternating order A,B,B,A,... in one process. Each repetition
builds fresh verifiers. Statistics: median, quartiles, paired median difference with a percentile
bootstrap 95% CI (10,000 resamples, seed 20261203) and a two-sided Wilcoxon signed-rank test
(normal approximation with tie correction).
"""
import csv, hashlib, itertools, json, math, os, platform, random, re, statistics, sys, time
from pathlib import Path

ROOT = Path(sys.argv[1]).resolve()
REPS = int(sys.argv[2]) if len(sys.argv) > 2 else 30
EVID = ROOT / '3_Research_Code_and_Evidence'
SRC = EVID / 'GitHub_Push_2026-11-21/smt-access-control-conflicts/src'
REPO = SRC.parent
DLL = EVID / 'External_Dataset_Study_2026-09/experiments/new_datasets/runtime/python_packages/z3/lib/libz3.dll'
os.environ['Z3_LIBRARY'] = str(DLL)
_dll_handle = os.add_dll_directory(str(DLL.parent))
sys.path.insert(0, str(SRC))
sys.path.insert(0, str(EVID / 'Validity_Aware_Screening_Experiment_2026-12-02'))
from pcproof.model import normalize  # noqa: E402
from pcproof.verify import Verifier, can_skip_exact, eligible  # noqa: E402
from research import xacml  # noqa: E402
from validity_screen import contradiction  # noqa: E402

OUT = Path(__file__).resolve().parents[1] / 'results'
OUT.mkdir(exist_ok=True)
TIMEOUT = 10000
inputs = []  # (dataset, path) for hashing


def load(p):
    inputs.append(p)
    return json.loads(p.read_text(encoding='utf-8'))


# ---------------- load the seven main datasets as CPM models ----------------
def poliver_models():
    OTHER = '__OTHER__'
    conv = EVID / 'External_XACML_Dataset_PoliVer_2026/converted'
    models = {}
    for folder in sorted({p.parent for p in conv.rglob('*.xml')}):
        parsed = {}
        for f in sorted(folder.glob('*.xml')):
            name = 'P%02d' % int(re.search(r'_(\d+)\.xml$', f.name).group(1))
            try:
                parsed[name] = xacml.parse_file(f, name)
                inputs.append(f)
            except Exception:
                pass
        if len(parsed) < 2:
            continue
        attrs, sources, rules = {}, {}, []
        for name, x in parsed.items():  # same composition as run_thesis_pipeline.merge
            c = x['cpm']
            for a, d in c['attributes'].items():
                if a not in attrs:
                    attrs[a] = json.loads(json.dumps(d)); continue
                e = attrs[a]
                if d['type'] == 'enum':
                    e['values'] = sorted({v for v in e['values'] + d['values'] if not v.startswith(OTHER)}) + [OTHER]
                elif d['type'] == 'int':
                    e['min'], e['max'] = min(e['min'], d['min']), max(e['max'], d['max'])
            for s, v in c['sources'].items():
                sources[name] = v
            for r in c['rules']:
                rules.append({'id': name + '::' + r['effect'], 'source': name, 'effect': r['effect'], 'condition': r['condition']})
        for d in attrs.values():
            if d['type'] == 'enum':
                d['values'] = sorted(v for v in d['values'] if not v.startswith(OTHER)) + [OTHER]
        models[folder.relative_to(conv).as_posix()] = normalize(
            {'schema_version': 'cpm-1', 'attributes': attrs, 'sources': sources, 'rules': rules})
    return models


V2 = EVID / 'Dataset_v2_2026-11-27/ground_truth'
datasets = {}
datasets['Cross-source regulatory corpus'] = {'corpus': normalize(load(V2 / 'v1_model_cpm.json'))}
datasets['Extended regulatory corpus'] = {'extended': normalize(load(
    EVID / 'Extended_Corpus_2026-11-29/results/case_study_v2/model_v2_all_rules.json'))}
e4 = load(V2 / 'E4_privacylfp_pair_models_cpm.json')
datasets['HIPAA against GLBA, literal'] = {k: normalize(v) for k, v in e4.items() if k.startswith('literal ')}
datasets['HIPAA against GLBA, bridged'] = {k: normalize(v) for k, v in e4.items() if k.startswith('bridged ')}
datasets['PoliVer conflict dataset'] = poliver_models()
prior = ROOT / '9_Archive/Thesis_Development_2026-09_to_11-20/Research_Completion/Revision_2026_10_21/prior_comparison/primary_v2'
datasets['Prior-tool comparison cases'] = {p.parent.name: normalize(load(p)) for p in sorted(prior.glob('C*/model.json'))}
def frozen_input(case):  # C01-C04 mix XACML and Rego sources: use the model their importers produced
    imported = REPO / 'data/challenge/execution/cases' / case / 'imported_model.json'
    return imported if imported.exists() else REPO / 'data/challenge/design/cases' / case / 'input.json'
datasets['Frozen repair challenge'] = {c.name: normalize(load(frozen_input(c.name))) for c in
                                       sorted((REPO / 'data/challenge/design/cases').glob('C*'))}
datasets['Chained-priority benchmark'] = {p.parent.name: normalize(load(p)) for p in
                                          sorted((REPO / 'results/chain_study/cases').glob('K*/input.json'))}


def orient(a, b):
    return (a, b) if a['effect'] == 'Permit' else (b, a)


def stage2(model, a, b):
    permit, deny = orient(a, b)
    if can_skip_exact(a, b):
        return 'equality'
    if contradiction(permit['condition'], deny['condition'], model.get('validity', True)) is not None:
        return 'logical'
    return None


# ---------------- part 1: labels and soundness ----------------
rows, summary = [], {}
for ds, models in datasets.items():
    s = dict(models=len(models), pairs=0, conflicts=0, kept=0, set_aside_equality=0, set_aside_logical=0,
             conflicts_set_aside=0, unresolved=0)
    for key, m in models.items():
        v = Verifier(m, TIMEOUT)
        for a, b in eligible(m):
            permit, deny = orient(a, b)
            reason = stage2(m, a, b)
            status = v.pair(permit, deny)['status']
            s['pairs'] += 1
            s['conflicts'] += status == 'SAT'
            s['unresolved'] += status not in ('SAT', 'UNSAT')
            if reason:
                s['set_aside_' + reason] += 1
                s['conflicts_set_aside'] += status == 'SAT'
            else:
                s['kept'] += 1
            rows.append(dict(dataset=ds, model=key, permit=permit['id'], deny=deny['id'], z3=status,
                             stage2='kept' if reason is None else 'set aside (%s)' % reason))
    assert s['conflicts_set_aside'] == 0, (ds, s)
    s['reduction_pct'] = round(100 * (s['pairs'] - s['kept']) / s['pairs'], 1) if s['pairs'] else None
    summary[ds] = s
    print(ds, s, flush=True)

with (OUT / 'pairs.csv').open('w', encoding='utf-8', newline='') as h:
    w = csv.DictWriter(h, fieldnames=list(rows[0])); w.writeheader(); w.writerows(rows)

# archived labels for comparison
checks = {}
corp = {(r['permit_rule'], r['deny_rule']): r['z3_verdict'] for r in csv.DictReader(open(V2 / 'v1_pairs.csv', encoding='utf-8'))}
checks['Cross-source regulatory corpus'] = all(corp[(r['permit'], r['deny'])] == r['z3'] for r in rows if r['dataset'] == 'Cross-source regulatory corpus')
e4lab = {}
for r in csv.DictReader(open(V2 / 'E4_privacylfp_pairs.csv', encoding='utf-8')):
    e4lab['%s %s vs %s' % (r['part'].removeprefix('E4_'), r['permit_rule'], r['deny_rule'])] = r['z3_verdict']
checks['HIPAA against GLBA'] = all(e4lab[r['model']] == r['z3'] for r in rows if r['dataset'].startswith('HIPAA'))
pv = {}
for r in csv.DictReader(open(EVID / 'External_XACML_Dataset_PoliVer_2026/results_converted/pairs.csv', encoding='utf-8')):
    pv[(r['group'], frozenset((r['rule_a'], r['rule_b'])))] = r['z3_status']
checks['PoliVer conflict dataset'] = all(pv[(r['model'], frozenset((r['permit'], r['deny'])))] == r['z3']
                                         for r in rows if r['dataset'] == 'PoliVer conflict dataset')
cmp_rows = json.loads((REPO / 'results/earlier/prior_tool_comparison/comparison_rows.json').read_text(encoding='utf-8'))
exp = {c['id']: c['finite_expected'] for c in cmp_rows}
checks['Prior-tool comparison cases'] = all(exp[r['model']] == r['z3'] for r in rows if r['dataset'] == 'Prior-tool comparison cases')
summary_checks = {k: bool(v) for k, v in checks.items()}
print('archived label agreement:', summary_checks, flush=True)


# ---------------- part 2: repeated timing ----------------
def run_mode(models, mode):
    t = time.perf_counter()
    for m in models.values():
        v = Verifier(m, TIMEOUT)
        for a, b in eligible(m):
            if mode == 'B' and stage2(m, a, b):
                continue
            permit, deny = orient(a, b)
            v.pair(permit, deny)
    return time.perf_counter() - t


def quart(x):
    q = statistics.quantiles(x, n=4, method='inclusive')
    return [round(q[0], 4), round(statistics.median(x), 4), round(q[2], 4)]


def wilcoxon(d):
    d = [x for x in d if x != 0]
    n = len(d)
    if n == 0:
        return 1.0
    ranks = sorted(range(n), key=lambda i: abs(d[i]))
    r = [0.0] * n
    i = 0
    ties = 0
    while i < n:
        j = i
        while j + 1 < n and abs(d[ranks[j + 1]]) == abs(d[ranks[i]]):
            j += 1
        for k in range(i, j + 1):
            r[ranks[k]] = (i + j) / 2 + 1
        t = j - i + 1
        ties += t ** 3 - t
        i = j + 1
    wplus = sum(r[i] for i in range(n) if d[i] > 0)
    mu = n * (n + 1) / 4
    sd = math.sqrt(n * (n + 1) * (2 * n + 1) / 24 - ties / 48)
    z = (wplus - mu) / sd if sd else 0.0
    return 2 * (1 - 0.5 * (1 + math.erf(abs(z) / math.sqrt(2))))


rng = random.Random(20261203)
timing = {}
for ds, models in datasets.items():
    run_mode(models, 'A'); run_mode(models, 'B')  # warm-up, not recorded
    A, B = [], []
    for i in range(REPS):
        order = 'AB' if i % 2 == 0 else 'BA'
        for mode in order:
            (A if mode == 'A' else B).append(run_mode(models, mode))
    diff = [b - a for a, b in zip(A, B)]
    boots = sorted(statistics.median(rng.choices(diff, k=len(diff))) for _ in range(10000))
    timing[ds] = dict(repetitions=REPS,
                      exhaustive_s_q1_median_q3=quart(A), stage2_s_q1_median_q3=quart(B),
                      median_difference_s=round(statistics.median(diff), 4),
                      bootstrap95_median_difference_s=[round(boots[249], 4), round(boots[9749], 4)],
                      median_ratio=round(statistics.median(B) / statistics.median(A), 3),
                      wilcoxon_p=float('%.3g' % wilcoxon(diff)),
                      raw_exhaustive_s=[round(x, 5) for x in A], raw_stage2_s=[round(x, 5) for x in B])
    print(ds, {k: v for k, v in timing[ds].items() if not k.startswith('raw')}, flush=True)

z3v = None
try:
    from pcproof.native_z3 import NativeZ3
    z3v = NativeZ3().version() if hasattr(NativeZ3(), 'version') else None
except Exception:
    pass
result = dict(
    stage2='necessary-equality filter (Proposition 4.3) or logical prefilter; Z3 on every kept pair',
    summary=summary, archived_label_agreement=summary_checks, timing=timing,
    environment=dict(python=platform.python_version(), platform=platform.platform(), processor=platform.processor(),
                     cpu_count=os.cpu_count(), z3_library=str(DLL.name), z3_version=z3v, timeout_ms=TIMEOUT),
    input_sha256={str(p.relative_to(ROOT)).replace('\\', '/'): hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs})
(OUT / 'summary.json').write_text(json.dumps(result, indent=1, ensure_ascii=False) + '\n', encoding='utf-8')
print('done')
