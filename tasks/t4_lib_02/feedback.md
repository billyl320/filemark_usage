# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t4_lib_02/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 81)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 9]
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 2 (line 106)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 12]
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 3 (line 113)

**Selected text:**
```
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 13]
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 4 (line 128)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 15]
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

