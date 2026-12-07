# Stage 2 (mandatory sound pruning) on the datasets of the thesis (per dataset, and per dataset group in Part 3)

Study of 3 December 2026 for the thesis (Sections 4.1.6, 5.3 and 5.6; Table 5.3 and Table 5.10).

## What Stage 2 is

- **Necessary-equality filter** (`can_skip_exact` in `pcproof/verify.py`, Proposition S4.3(a) of the formal supplement): sets a pair aside
  when the positive equalities that both conditions require give one attribute two different values.
- **Logical prefilter** (`contradiction` in `../Validity_Aware_Screening_Experiment_2026-12-02/validity_screen.py`,
  Proposition S4.3(b) of the formal supplement): Boolean propagation over the Permit condition, the Deny condition and the validity
  predicate, with every comparison an opaque atom; sets a pair aside when propagation reaches a contradiction.
- Every pair that neither filter sets aside goes to Z3. Both filters are sound, so no conflict can be lost.

## Datasets (Table 3.1 of the thesis)

| Dataset | Input used |
|---|---|
| Cross-source regulatory corpus | `Dataset_v2_2026-11-27/ground_truth/v1_model_cpm.json` |
| Extended regulatory corpus | `Extended_Corpus_2026-11-29/results/case_study_v2/model_v2_all_rules.json` |
| HIPAA against GLBA (literal, bridged) | `Dataset_v2_2026-11-27/ground_truth/E4_privacylfp_pair_models_cpm.json` |
| PoliVer conflict dataset | groups composed from `External_XACML_Dataset_PoliVer_2026/converted/**.xml` (as in its pipeline) |
| Prior-tool comparison cases | `9_Archive/.../Revision_2026_10_21/prior_comparison/primary_v2/C*/model.json` |
| Frozen repair challenge | `data/challenge/execution/cases/Cxx/imported_model.json` (C01-C04), else `data/challenge/design/cases/Cxx/input.json` |
| Chained-priority benchmark | `results/chain_study/cases/K*/input.json` |

The SHA-256 of every input file is in `results/summary.json` (`input_sha256`).

## Part 1: soundness (Z3 on every eligible pair, including the pairs Stage 2 sets aside)

| Dataset | Models | Eligible pairs | Conflicts | Set aside: equality | Set aside: logical | Kept for Z3 | Conflicts set aside | Reduction % |
|---|---|---|---|---|---|---|---|---|
| Cross-source regulatory corpus | 1 | 131 | 7 | 124 | 0 | 7 | 0 | 94.7 |
| Extended regulatory corpus | 1 | 654 | 15 | 639 | 0 | 15 | 0 | 97.7 |
| HIPAA against GLBA, literal | 348 | 348 | 348 | 0 | 0 | 348 | 0 | 0.0 |
| HIPAA against GLBA, bridged | 348 | 348 | 232 | 0 | 116 | 232 | 0 | 33.3 |
| PoliVer conflict dataset | 6 | 42 | 22 | 10 | 9 | 23 | 0 | 45.2 |
| Prior-tool comparison cases | 24 | 24 | 12 | 3 | 1 | 20 | 0 | 16.7 |
| Frozen repair challenge | 12 | 416 | 309 | 0 | 72 | 344 | 0 | 17.3 |
| Chained-priority benchmark | 20 | 185 | 106 | 8 | 0 | 177 | 0 | 4.3 |
| **All** | | **2,148** | **1,051** | 784 | 198 | 1,166 | **0** | 45.7 |

- No pair was unresolved (0). The script asserts that no SAT pair is set aside.
- Fresh Z3 verdicts agree with the saved labels: Cross-source regulatory corpus: yes, HIPAA against GLBA: yes, PoliVer conflict dataset: yes, Prior-tool comparison cases: yes.
- Per-pair record: `results/pairs.csv` (dataset, model, Permit rule, Deny rule, Z3 verdict, Stage 2 decision).

## Part 2: paired timing (30 repetitions per dataset)

One process per dataset run; one unrecorded warm-up of each mode; then 30 repetitions of each mode,
alternating which mode goes first (AB, BA, ...). Mode A = Z3 on every eligible pair; mode B = Stage 2, then Z3
on the kept pairs. Both build a fresh solver query per pair that reaches Z3; B includes its own filter time.
Statistics: medians and quartiles; median of the paired differences B - A with a 95% percentile bootstrap
interval (10,000 resamples, seed 20261203); two-sided Wilcoxon signed-rank test, normal approximation with
tie correction (implemented in the script; SciPy is not installed). Raw times are in `results/summary.json`.

| Dataset | A median (Q1-Q3) s | B median (Q1-Q3) s | Median difference s [95% CI] | Ratio B/A | Wilcoxon p |
|---|---|---|---|---|---|
| Cross-source regulatory corpus | 1.36 (1.35-1.49) | 0.090 (0.088-0.099) | -1.27 [-1.31, -1.26] | 0.066 | 1.73e-06 |
| Extended regulatory corpus | 7.03 (6.93-7.47) | 0.204 (0.200-0.220) | -6.83 [-7.08, -6.75] | 0.029 | 1.73e-06 |
| HIPAA against GLBA, literal | 6.15 (6.04-6.64) | 6.41 (6.23-7.20) | 0.199 [0.138, 0.311] | 1.043 | 0.000136 |
| HIPAA against GLBA, bridged | 5.22 (5.17-5.28) | 4.08 (4.05-4.12) | -1.16 [-1.18, -1.11] | 0.781 | 1.73e-06 |
| PoliVer conflict dataset | 0.475 (0.470-0.517) | 0.306 (0.301-0.334) | -0.170 [-0.174, -0.168] | 0.645 | 1.73e-06 |
| Prior-tool comparison cases | 0.269 (0.265-0.274) | 0.234 (0.231-0.236) | -0.035 [-0.037, -0.034] | 0.87 | 1.73e-06 |
| Frozen repair challenge | 4.96 (4.84-5.15) | 4.44 (4.39-4.74) | -0.436 [-0.542, -0.411] | 0.895 | 2.84e-05 |
| Chained-priority benchmark | 2.17 (2.13-2.29) | 2.10 (2.07-2.24) | -0.076 [-0.093, -0.047] | 0.967 | 0.00822 |

## Environment

- Windows machine: Intel Core i7-7700HQ (4 cores, 8 threads), 16 GB; platform `Windows-11-10.0.26200-SP0`.
- CPython 3.12.14; native Z3 4.15.4.0 (`libz3.dll` from
  `External_Dataset_Study_2026-09/experiments/new_datasets/runtime/python_packages/z3/lib`); solver timeout 10000 ms.
- Package code: `GitHub_Push_2026-11-21/smt-access-control-conflicts/src` (unchanged).
- Limits: one machine, other processes not stopped; p-values describe run-to-run variation on this machine.

## Command

```
cd scripts
python -I -B run_stage2.py "<path to Full thesis>" 30 > ../results/run_log.txt
```

## Files and hashes

- `scripts/run_stage2.py`  SHA-256 `54a09daabcb4dfa5d7b4052a311f81978e80fb677e6b475c93447ed798a1cb43`
- `results/summary.json`  SHA-256 `ef5015de197cdae6af60e5058dfb9000453b8a4709cd656d51b74c3e5173661d`
- `results/pairs.csv`  SHA-256 `257c499a4287758e7768349368977a8bced4b13f3ab41b587a6e66740dea0b1e`
- `results/run_log.txt`  SHA-256 `ec98daa71690648ea2b7bf5df73da2980c60bc212950e426cb8070e9018a3a85`
- `figure/figure_5_1_stage2_mandatory.svg`  SHA-256 `b04ebc8a625c832a0fa61d6bc3800acf783e9c4a058166932855710d93c80233`
- `figure/figure_5_1_stage2_mandatory.png`  SHA-256 `9b226e9d5236ddb2c192e9d6c07e5a5a735636f3ef3cfec3b18944ce1873cd56`

The figure is Figure 4.8 of the thesis (Stage 2 drawn as mandatory sound pruning), rendered
from the SVG with Microsoft Edge in headless mode at 2600 x 3425 pixels.

## Part 3: the three dataset groups of the thesis, each timed as one workload (6 December 2026)

The thesis reports the datasets in three groups (Table 3.1): public dataset (PoliVer); regulatory datasets (cross-source
corpus, its extension, HIPAA against GLBA literal and bridged); synthetic benchmarks (prior-tool cases, frozen repair
challenge, chained-priority benchmark). `scripts/run_group_timing.py` loads the same inputs as `run_stage2.py` (code
copied unchanged; `run_stage2.py` and its results above are untouched) and changes only the unit of timing: one
repetition of a mode checks every model of every member of the group, back to back. Same protocol as Part 2
(warm-up, 30 repetitions per mode in AB/BA order, bootstrap seed 20261203, Wilcoxon). Results: `results/group_timing/`.

Counts: Z3 was run again on every pair of every group; the script asserts that no SAT pair is set aside and that each
group's counts equal the sum of its members' counts in `results/summary.json`.

| Group | Models | Eligible pairs | Conflicts | Set aside: equality + logical | Kept for Z3 | Reduction % (member range) |
|---|---|---|---|---|---|---|
| Regulatory datasets | 698 | 1,481 | 602 | 763 + 116 | 602 | 59.4 (0.0-97.7) |
| Public dataset (PoliVer) | 6 | 42 | 22 | 10 + 9 | 23 | 45.2 (45.2-45.2) |
| Synthetic benchmarks | 56 | 625 | 427 | 11 + 73 | 541 | 13.4 (4.3-17.3) |

| Group | A median (Q1-Q3) s | B median (Q1-Q3) s | Median difference s [95% CI] | Ratio B/A | B faster in | Wilcoxon p |
|---|---|---|---|---|---|---|
| Regulatory datasets | 19.3496 (19.1731-19.7801) | 10.5809 (10.438-11.0716) | -8.8036 [-8.939, -8.5729] | 0.547 | 30 of 30 | 1.73e-06 |
| Public dataset (PoliVer) | 0.4651 (0.4572-0.4716) | 0.2957 (0.2927-0.2989) | -0.1678 [-0.1736, -0.1642] | 0.636 | 30 of 30 | 1.73e-06 |
| Synthetic benchmarks | 7.1633 (7.1106-7.6395) | 6.6703 (6.5582-6.8445) | -0.5249 [-0.5881, -0.4744] | 0.931 | 29 of 30 | 2.13e-06 |

Command (same environment as above, run 6 Dec 2026 14:06-14:30):

```
cd scripts
python -I -B run_group_timing.py "<path to Full thesis>" 30 > ../results/group_timing/run_log.txt
```
