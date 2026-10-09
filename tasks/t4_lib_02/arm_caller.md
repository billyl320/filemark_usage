# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t4_lib_02/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 171)

**Selected text:**
```
res_9 <- analyze_block_9(d)
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 2 (line 174)

**Selected text:**
```
res_12 <- analyze_block_12(d)
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 3 (line 175)

**Selected text:**
```
res_13 <- analyze_block_13(d)
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 4 (line 177)

**Selected text:**
```
res_15 <- analyze_block_15(d)
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

