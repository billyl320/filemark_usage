# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t4_lib_04/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 165)

**Selected text:**
```
res_1 <- analyze_block_1(d)
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 2 (line 169)

**Selected text:**
```
res_5 <- analyze_block_5(d)
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 3 (line 175)

**Selected text:**
```
res_11 <- analyze_block_11(d)
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 4 (line 177)

**Selected text:**
```
res_13 <- analyze_block_13(d)
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

