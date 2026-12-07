# Logical prefilter of Stage 2 (validity-aware Boolean propagation)

This folder holds `validity_screen.py`, the logical prefilter that Stage 2 uses (Section 4.1.6 of the thesis; Proposition S4.3(b) of the formal supplement). The Stage 2 scripts in `../Stage2_Main_Datasets_2026-12-03/scripts/` import it from this path, so the folder name must stay as it is.

## What it does

`contradiction(permit_condition, deny_condition, validity)` treats every comparison as an opaque atom, requires all three expressions to be true, and propagates truth values through AND, OR and NOT. It returns an explanation when two requirements on the same expression disagree, or when every branch of a required OR is false. It returns `None` otherwise.

- A non-`None` answer proves that no valid request satisfies both conditions, so the pair can be set aside without a solver call.
- A `None` answer proves nothing, and the pair goes to Z3. The filter can only remove pairs that have no conflict.

The results of Stage 2 on every dataset of the thesis are in `../Stage2_Main_Datasets_2026-12-03/`.
