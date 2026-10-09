# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_03/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 917)

**Selected text:**
```
res_2 <- analyze_block_2(d)
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 2 (line 920)

**Selected text:**
```
res_5 <- analyze_block_5(d)
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

## Comment 3 (line 959)

**Selected text:**
```
res_44 <- analyze_block_44(d)
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 4 (line 1004)

**Selected text:**
```
res_89 <- analyze_block_89(d)
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 5 (line 1010)

**Selected text:**
```
res_95 <- analyze_block_95(d)
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

