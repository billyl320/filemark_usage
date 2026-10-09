# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_05/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 166)

**Selected text:**
```
list(rmse = rmse, r2 = r2, n = nrow(d))
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 2 (line 349)

**Selected text:**
```
list(sdz = sdz, mnz = mnz)
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 3 (line 549)

**Selected text:**
```
list(sdz = sdz, mnz = mnz)
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 4 (line 734)

**Selected text:**
```
list(mu = mu, sdv = sdv, rng = rng)
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

## Comment 5 (line 756)

**Selected text:**
```
list(cnt = cnt, prop = prop)
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

