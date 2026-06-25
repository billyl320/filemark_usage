# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t1_kfold_01/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (lines 3–4)

**Selected text:**
```
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)
```

**Feedback:** Implement 5-fold cross-validation by hand (base R only) for lm(mpg ~ wt + hp). Use set.seed(1) before assigning folds. Store the number of folds in 'k' (= 5).

---

## Comment 2 (line 4)

**Selected text:**
```
# (base R only; do not use any CV package)
```

**Feedback:** Store the per-fold test RMSEs in a numeric vector named 'fold_rmse' of length 5.

---

## Comment 3 (line 4)

**Selected text:**
```
# (base R only; do not use any CV package)
```

**Feedback:** Store the overall cross-validated RMSE (the mean of the per-fold RMSEs) in 'cv_rmse'.

---

