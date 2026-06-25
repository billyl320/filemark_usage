# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/ml_acc_02/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 5)

**Selected text:**
```
# (no held-out accuracy computed)
```

**Feedback:** Compute predictive accuracy properly: with set.seed(1) make a 70/30 train/test split, fit on train, predict probabilities on test, threshold at 0.5, and store the test accuracy (in [0,1]) as 'test_acc'.

---

