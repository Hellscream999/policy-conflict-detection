"""Cross-check of the exact pruned search used by build_ground_truth.py for large E4 pairs.

usage:  python -I -B check_pruned_search.py <dataset v2 folder>

On every pair where full enumeration is possible, it runs the pruned search too and
counts disagreements: v1 pairs are re-enumerated here (small grids); for E4 it uses the
full-enumeration verdicts in ground_truth/E4_privacylfp_pairs.csv. It reuses the
functions of build_ground_truth.py (the part before the run) and writes nothing.
"""
import csv, json, sys, itertools, time
sys.dont_write_bytecode = True
ds = sys.argv[1]
src = open(ds + '/scripts/build_ground_truth.py', encoding='utf-8').read()
head = src.split('\nsummary = {}')[0]
sys.argv = ['x', ds]
g = {'__name__': 'fns'}
exec(compile(head, 'build_ground_truth_head', 'exec'), g)
t0 = time.time()
def srch(m, p, d):
    val = m.get('validity', True); order = []
    for e in (p['condition'], d['condition'], val): g['in_order'](e, order)
    return 'SAT' if g['search']([val, p['condition'], d['condition']], order, m['attributes']) else 'UNSAT'
n = bad = 0
m = json.load(open(ds + '/ground_truth/v1_model_cpm.json', encoding='utf-8'))
R = m['rules']; val = m.get('validity', True)
for p in R:
    for d in R:
        if p['effect'] != 'Permit' or d['effect'] != 'Deny' or p['source'] == d['source']: continue
        names = sorted(g['attrs_of'](p['condition'], set()) | g['attrs_of'](d['condition'], set()) | g['attrs_of'](val, set()))
        brute = any(g['holds'](val, r) and g['holds'](p['condition'], r) and g['holds'](d['condition'], r)
                    for r in (dict(zip(names, c)) for c in itertools.product(*[g['values'](m['attributes'][a]) for a in names])))
        n += 1; bad += (srch(m, p, d) != ('SAT' if brute else 'UNSAT'))
nv1 = n
models = json.load(open(ds + '/ground_truth/E4_privacylfp_pair_models_cpm.json', encoding='utf-8'))
rows = list(csv.DictReader(open(ds + '/ground_truth/E4_privacylfp_pairs.csv', encoding='utf-8')))
for r in rows:
    if r['enumeration_method'] != 'full-enumeration': continue
    mm = models['%s %s vs %s' % (r['part'][3:], r['permit_rule'], r['deny_rule'])]
    rr = {x['id']: x for x in mm['rules']}
    n += 1; bad += (srch(mm, rr[r['permit_rule']], rr[r['deny_rule']]) != r['enumeration_verdict'])
print('v1 pairs', nv1, 'E4 full-enumeration pairs', n - nv1, 'total', n, 'disagreements', bad, 'secs', round(time.time() - t0))
