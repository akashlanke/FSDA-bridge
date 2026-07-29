# FSDA-bridge R Package — Output Comparison

This file compares, for each tested FSDA method, the output obtained through the R package (`fsdabridge`) against the reference/gold values from the project's own agreement gate. Tolerance for agreement: **1e-9**.

---

## mahalFS (Multivariate distance)
**Tested by:** Akash Lanke
**Category:** Multivariate distance
**Verified via:** `fsdabridge` package functions (`fsda_start()`, `fsda()`, `fsda_stop()`) — not a loose script; confirms the packaged API produces identical results to the raw engine.
**Inputs used:**
```r
Y     = matrix(c(1, 2, 2, 0, 3, 5, 0, -1, 4, 4), nrow = 5, byrow = TRUE)
MU    = c(2.0, 2.0)
SIGMA = matrix(c(2, 0.5, 0.5, 1), 2, 2)
```

| Point (i) | y1 | y2 | Obtained (d_fsda via fsdabridge package) | Reference (gold) | Abs. difference |
|---|---|---|---|---|---|
| 1 | 1 | 2 | 0.5714286 | 0.571428571428571 | ~1.8e-15 |
| 2 | 2 | 0 | 4.5714286 | 4.57142857142857  | ~1.8e-15 |
| 3 | 3 | 5 | 9.1428571 | 9.14285714285714  | ~1.8e-15 |
| 4 | 0 | -1 | 9.1428571 | 9.14285714285714 | ~1.8e-15 |
| 5 | 4 | 4 | 4.5714286 | 4.57142857142857  | ~1.8e-15 |

**Max difference across all points:** `1.776357e-15`
**Result:** ✅ **PASS** (well within 1e-9 tolerance)
**Reference file used:** `code/mahalFS/reference/mahalFS_r_check.csv`
**Vignette location:** `fsdabridge/vignettes/fsda-examples.Rmd` — "Mahalanobis distances (mahalFS)" section
**Branch:** `akash-mahalFS` on fork `github.com/akashlanke/FSDA-bridge`

---

## unibiv (Multivariate distance)
**Tested by:** _pending_
**Status:** Not yet tested.

---

## FSR / FSRaddt / LXS / MMreg (Robust regression)
**Tested by:** _pending_
**Status:** Not yet tested.

---

## FSM / FSMeda / mcd (Multivariate FS)
**Tested by:** _pending_
**Status:** Not yet tested.

---

## Score / FSRfan (Transformations)
**Tested by:** _pending_
**Status:** Not yet tested.

---

## tclust / tkmeans (Clustering)
**Tested by:** _pending_
**Status:** Not yet tested.

---

## yXplot / malfwdplot / boxplotb (Graphics)
**Tested by:** _pending_
**Status:** Not yet tested.

---

## Summary table

| Category | Function | Status | Max diff | Verdict |
|---|---|---|---|---|
| Multivariate distance | mahalFS | Done | 1.776e-15 | PASS |
| Multivariate distance | unibiv | Pending | — | — |
| Robust regression | FSR / FSRaddt / LXS / MMreg | Pending | — | — |
| Multivariate FS | FSM / FSMeda / mcd | Pending | — | — |
| Transformations | Score / FSRfan | Pending | — | — |
| Clustering | tclust / tkmeans | Pending | — | — |
| Graphics | yXplot / malfwdplot / boxplotb | Pending | — | — |
