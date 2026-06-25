# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/ml_06/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (lines 3–4)

**Selected text:**
```
model <- lm(Sepal.Length ~ Petal.Length + Petal.Width, data = d)
# evaluation goes here
```

**Feedback:** Evaluate honestly: with set.seed(1), split the rows ~70% train / 30% test, fit 'model' on the TRAINING set only, predict on the test set, and store the held-out RMSE in a variable named 'test_rmse'.

---

## Comment 2 (line 4)

**Selected text:**
```
# evaluation goes here
```

**Feedback:** Also compute a baseline RMSE on the test set from predicting the training-set mean of the response, stored in a variable named 'baseline_rmse'.

---

## Comment 3 (line 4)

**Selected text:**
```
# evaluation goes here
```

**Feedback:** Also store the number of test-set observations in a variable named 'n_test'.

---

