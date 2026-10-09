# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t4_lib_06/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 23)

**Selected text:**
```
list(rmse = rmse, r2 = r2, n = nrow(d))
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 2 (line 53)

**Selected text:**
```
list(cnt = cnt, prop = prop)
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 3 (line 63)

**Selected text:**
```
list(rmse = rmse, r2 = r2, n = nrow(d))
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 4 (line 71)

**Selected text:**
```
list(mu = mu, sdv = sdv, rng = rng)
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

