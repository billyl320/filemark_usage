# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t5_lib_04/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 476)

**Selected text:**
```
res_11 <- analyze_block_11(d)
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 2 (line 478)

**Selected text:**
```
res_13 <- analyze_block_13(d)
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 3 (line 487)

**Selected text:**
```
res_22 <- analyze_block_22(d)
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 4 (line 498)

**Selected text:**
```
res_33 <- analyze_block_33(d)
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

