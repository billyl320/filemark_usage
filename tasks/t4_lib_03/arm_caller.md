# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t4_lib_03/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 166)

**Selected text:**
```
res_5 <- analyze_block_5(d)
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

## Comment 2 (line 167)

**Selected text:**
```
res_6 <- analyze_block_6(d)
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 3 (line 170)

**Selected text:**
```
res_9 <- analyze_block_9(d)
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 4 (line 173)

**Selected text:**
```
res_12 <- analyze_block_12(d)
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

