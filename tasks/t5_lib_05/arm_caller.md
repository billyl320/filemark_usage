# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t5_lib_05/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 467)

**Selected text:**
```
res_2 <- analyze_block_2(d)
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 2 (line 490)

**Selected text:**
```
res_25 <- analyze_block_25(d)
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 3 (line 513)

**Selected text:**
```
res_48 <- analyze_block_48(d)
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

## Comment 4 (line 515)

**Selected text:**
```
res_50 <- analyze_block_50(d)
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

