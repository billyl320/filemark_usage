# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t4_lib_03/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 53)

**Selected text:**
```
list(mu = mu, sdv = sdv, rng = rng)
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

## Comment 2 (line 60)

**Selected text:**
```
list(gm = gm, counts = counts)
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 3 (line 85)

**Selected text:**
```
list(rmse = rmse, r2 = r2, n = nrow(d))
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 4 (line 108)

**Selected text:**
```
list(sdz = sdz, mnz = mnz)
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

