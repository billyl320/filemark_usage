# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t3_lib_06/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 18)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 1]
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 2 (line 36)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 3]
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 3 (line 43)

**Selected text:**
```
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 4]
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

