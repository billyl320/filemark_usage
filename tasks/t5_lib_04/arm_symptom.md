# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t5_lib_04/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 107)

**Selected text:**
```
list(sdz = sdz, mnz = mnz)
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 2 (line 124)

**Selected text:**
```
list(rmse = rmse, r2 = r2, n = nrow(d))
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 3 (line 194)

**Selected text:**
```
list(cnt = cnt, prop = prop)
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 4 (line 284)

**Selected text:**
```
list(rmse = rmse, r2 = r2, n = nrow(d))
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

