# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t4_lib_05/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 30)

**Selected text:**
```
list(rmse = rmse, r2 = r2, n = nrow(d))
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 2 (line 85)

**Selected text:**
```
list(gm = gm, counts = counts)
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 3 (line 110)

**Selected text:**
```
list(rmse = rmse, r2 = r2, n = nrow(d))
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 4 (line 140)

**Selected text:**
```
list(cnt = cnt, prop = prop)
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

