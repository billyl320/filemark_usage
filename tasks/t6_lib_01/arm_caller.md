# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_01/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 950)

**Selected text:**
```
res_35 <- analyze_block_35(d)
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 2 (line 963)

**Selected text:**
```
res_48 <- analyze_block_48(d)
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 3 (line 986)

**Selected text:**
```
res_71 <- analyze_block_71(d)
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 4 (line 994)

**Selected text:**
```
res_79 <- analyze_block_79(d)
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 5 (line 1002)

**Selected text:**
```
res_87 <- analyze_block_87(d)
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

