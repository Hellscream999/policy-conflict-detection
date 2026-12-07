# Sound pruning and Rego checking for cross-source access-control conflicts

**Author:** Rabea Badei Al Haj Eid

This repository holds the code, inputs, study scripts and raw results behind two manuscripts:

- *Sound pruning for complete SMT-based detection of cross-source access-control conflicts*
- *Checking HIPAA and GLBA rules as policy-as-code: SMT-based conflict detection and checked repair of Rego policies*

Both come from the author's M.Sc. thesis (Princess Sumaya University for Technology, supervisor Dr. Mu'awya Al-Dala'ien). The checking code is the thesis code, unchanged.

## Contents

| Folder | What is in it | Used by |
|---|---|---|
| `src/pcproof` | Checking core: Common Policy Model, SMT verifier with the necessary-equality filter (`can_skip_exact` in `verify.py`), native Z3 binding, one-step repair, Python export | Both |
| `src/research` | XACML and Rego adapters, Rego round trip, source-order compilation and the bounded refinement transaction | Both |
| `src/extensions` | `settled_refinement.py`: repair with settled-winner pair selection | Rego paper |
| `src/tests` | Unit tests and their fixtures | Both |
| `Stage2_Main_Datasets_2026-12-03` | Stage 2 on every dataset: `scripts/run_stage2.py`, the per-pair record `results/pairs.csv` (Z3 on every pair, including the pairs set aside), the paired timing study with the raw timings, and `results/summary.json` with the SHA-256 of every input | Both |
| `Validity_Aware_Screening_Experiment_2026-12-02` | `validity_screen.py`, the logical prefilter of Stage 2 | Both |
| `Dataset_v2_2026-11-27` | The 696 HIPAA–GLBA Rego pair policies, the XACML they were generated from, the transcription table with the report page of every rule (`part2_regulatory_extension/E4_privacylfp/TRANSCRIPTION.md`), the expected verdicts (`ground_truth/`), the build scripts and a datasheet | Both |
| `E4_Rego_Full_Method_2026-11-29` | The complete method on the 696 Rego policies: intake, exhaustive check, repair under both priority orders, OPA replay, the repaired Rego and the raw results | Rego paper |
| `data/challenge` | The frozen 12-case repair challenge (a Stage 2 input) | Pruning paper |
| `data/policies` | The cross-source regulatory corpus, its clause-to-rule mapping and its licence | Both |
| `results/chain_study/cases` | The 20 chained-priority cases (a Stage 2 input) | Pruning paper |
| `Extended_Corpus_2026-11-29/results/case_study_v2/model_v2_all_rules.json` | The extended regulatory corpus as a model (a Stage 2 input) | Pruning paper |
| `inputs/poliver_converted` | The PoliVer conflict dataset in the converted form the importer reads, with its MIT licence | Pruning paper |
| `inputs/prior_comparison_cases` | The 24 prior-tool comparison cases as models (a Stage 2 input) | Pruning paper |
| `tools/opa` | OPA 1.21.2 release record with checksums | Rego paper |

## Where the Stage 2 inputs are

`Stage2_Main_Datasets_2026-12-03/README.md` lists the inputs by the paths of the machine that ran the study. In this repository two of them are in `inputs/`:

| Path in the Stage 2 README | Path here |
|---|---|
| `External_XACML_Dataset_PoliVer_2026/converted/**.xml` | `inputs/poliver_converted/**.xml` |
| `9_Archive/.../prior_comparison/primary_v2/C*/model.json` | `inputs/prior_comparison_cases/C*/model.json` |

Every other input is at the path the README gives. The SHA-256 of every input is in `Stage2_Main_Datasets_2026-12-03/results/summary.json` (`input_sha256`), so each file can be checked before a rerun.

## Environment of the runs

- Windows 11, Intel Core i7-7700HQ, 16 GB memory
- CPython 3.12.14 and native Z3 4.15.4.0 (`pip install -r requirements.txt`)
- OPA 1.21.2 (`opa_windows_amd64.exe` from the official release; see `tools/opa/official_release.json`)

The study scripts are the ones used for the runs. Their input paths are set at the top of each script and point to the layout of the machine that ran them, so adjust those paths before running them again. Statuses, verdicts and counts should match exactly; times depend on the machine.

## Unit tests

```bash
cd src && python -m unittest discover -s tests
```

## Licences

- The regulatory corpus and its mapping: MIT, see `data/policies/LICENSE`.
- The HIPAA–GLBA data: see `Dataset_v2_2026-11-27/LICENSE.md`. The PrivacyLFP report and paper are not redistributed.
- The PoliVer dataset: MIT, see `inputs/poliver_converted/LICENSE`.
