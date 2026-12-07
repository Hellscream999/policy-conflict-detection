"""Stage 2 on the three dataset groups of thesis Table 3.1, each group timed as one workload.

usage: python -I -B run_group_timing.py <Full thesis folder> [repetitions]

Groups (thesis Table 3.1):
  Regulatory datasets  = cross-source regulatory corpus + extended regulatory corpus
                         + HIPAA against GLBA (literal and bridged)
  Public dataset       = PoliVer conflict dataset
  Synthetic benchmarks = prior-tool comparison cases + frozen repair challenge + chained-priority benchmark

Inputs, Stage 2, the verifier and the statistics are the same as in run_stage2.py (unchanged, copied here so
that the earlier per-dataset study and its results stay as they are). The only difference is the unit of
timing: one repetition of a mode checks every model of every member dataset of the group, back to back.

Part 1 (counts): Z3 on every eligible pair of every group; the script asserts that Stage 2 never sets aside a
SAT pair and that each group's counts equal the sum of its members' counts in ../results/summary.json.
Part 2 (timing): one unrecorded warm-up of each mode, then R repetitions of mode A (Z3 on all eligible pairs)
and mode B (Stage 2, then Z3 on the kept pairs), alternating A,B / B,A, in one process. Statistics: median,
quartiles, median paired difference with a percentile bootstrap 95% CI (10,000 resamples, seed 20261203) and a
two-sided Wilcoxon signed-rank test (normal approximation with tie correction).
"""
import hashlib, json, math, os, platform, random, re, statistics, sys, time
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

STUDY = Path(__file__).resolve().parents[1]
OUT = STUDY / 'results' / 'group_timing'
OUT.mkdir(parents=True, exist_ok=True)
TIMEOUT = 10000
inputs = []


def load(p):
    inputs.append(p)
    return json.loads(p.read_text(encoding='utf-8'))


# ---------------- load the datasets exactly as run_stage2.py does ----------------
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
        for name, x in parsed.items():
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
def frozen_input(case):
    imported = REPO / 'data/challenge/execution/cases' / case / 'imported_model.json'
    return imported if imported.exists() else REPO / 'data/challenge/design/cases' / case / 'input.json'
datasets['Frozen repair challenge'] = {c.name: normalize(load(frozen_input(c.name))) for c in
                                       sorted((REPO / 'data/challenge/design/cases').glob('C*'))}
datasets['Chained-priority benchmark'] = {p.parent.name: normalize(load(p)) for p in
                                          sorted((REPO / 'results/chain_study/cases').glob('K*/input.json'))}

GROUPS = {
    'Regulatory datasets': ['Cross-source regulatory corpus', 'Extended regulatory corpus',
                            'HIPAA against GLBA, literal', 'HIPAA against GLBA, bridged'],
    'Public dataset (PoliVer)': ['PoliVer conflict dataset'],
    'Synthetic benchmarks': ['Prior-tool comparison cases', 'Frozen repair challenge', 'Chained-priority benchmark'],
}
assert sorted(sum(GROUPS.values(), [])) == sorted(datasets)
# one workload per group: every model of every member dataset, in the order listed above
workloads = {g: [(ds, k, m) for ds in members for k, m in datasets[ds].items()] for g, members in GROUPS.items()}


def orient(a, b):
    return (a, b) if a['effect'] == 'Permit' else (b, a)


def stage2(model, a, b):
    permit, deny = orient(a, b)
    if can_skip_exact(a, b):
        return 'equality'
    if contradiction(permit['condition'], deny['condition'], model.get('validity', True)) is not None:
        return 'logical'
    return None


# ---------------- part 1: pooled counts, checked against the per-dataset study ----------------
earlier = json.loads((STUDY / 'results' / 'summary.json').read_text(encoding='utf-8'))['summary']
KEYS = ['pairs', 'conflicts', 'set_aside_equality', 'set_aside_logical', 'kept', 'conflicts_set_aside', 'unresolved']
counts = {}
for g, wl in workloads.items():
    s = dict(models=len(wl), **{k: 0 for k in KEYS})
    for ds, key, m in wl:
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
    assert s['conflicts_set_aside'] == 0, (g, s)
    member_sum = {k: sum(earlier[ds][k] for ds in GROUPS[g]) for k in KEYS}
    assert all(s[k] == member_sum[k] for k in KEYS), (g, s, member_sum)
    s['reduction_pct'] = round(100 * (s['pairs'] - s['kept']) / s['pairs'], 1)
    s['member_reduction_pct'] = {ds: earlier[ds]['reduction_pct'] for ds in GROUPS[g]}
    counts[g] = s
    print(g, s, flush=True)


# ---------------- part 2: paired timing, one workload per group ----------------
def run_mode(wl, mode):
    t = time.perf_counter()
    for ds, key, m in wl:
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
for g, wl in workloads.items():
    run_mode(wl, 'A'); run_mode(wl, 'B')  # warm-up, not recorded
    A, B = [], []
    for i in range(REPS):
        order = 'AB' if i % 2 == 0 else 'BA'
        for mode in order:
            (A if mode == 'A' else B).append(run_mode(wl, mode))
    diff = [b - a for a, b in zip(A, B)]
    boots = sorted(statistics.median(rng.choices(diff, k=len(diff))) for _ in range(10000))
    timing[g] = dict(repetitions=REPS, members=GROUPS[g],
                     exhaustive_s_q1_median_q3=quart(A), stage2_s_q1_median_q3=quart(B),
                     median_difference_s=round(statistics.median(diff), 4),
                     bootstrap95_median_difference_s=[round(boots[249], 4), round(boots[9749], 4)],
                     median_ratio=round(statistics.median(B) / statistics.median(A), 3),
                     b_faster_in_reps=sum(x < 0 for x in diff),
                     wilcoxon_p=float('%.3g' % wilcoxon(diff)),
                     raw_exhaustive_s=[round(x, 5) for x in A], raw_stage2_s=[round(x, 5) for x in B])
    print(g, {k: v for k, v in timing[g].items() if not k.startswith('raw')}, flush=True)

result = dict(
    stage2='necessary-equality filter (Proposition 4.3) or logical prefilter; Z3 on every kept pair',
    unit='one group = every model of every member dataset, checked back to back',
    groups=GROUPS, counts=counts, timing=timing,
    environment=dict(python=platform.python_version(), platform=platform.platform(), processor=platform.processor(),
                     cpu_count=os.cpu_count(), z3_library=str(DLL.name), timeout_ms=TIMEOUT),
    input_sha256={str(p.relative_to(ROOT)).replace('\\', '/'): hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs})
(OUT / 'summary.json').write_text(json.dumps(result, indent=1, ensure_ascii=False) + '\n', encoding='utf-8')
print('done')
