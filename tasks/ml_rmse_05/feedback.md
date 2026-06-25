# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/ml_rmse_05/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (lines 3–4)

**Selected text:**
```
model <- lm(rating ~ complaints + learning, data = d)
# (no evaluation on held-out data)
```

**Feedback:** Evaluate honestly: with set.seed(1), split the rows into ~70% train / 30% test, fit the model on the training set, predict on the test set, and store the held-out RMSE in a variable named 'test_rmse'.

---

