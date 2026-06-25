# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t3_lib_05/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 18)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 1]
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 2 (line 25)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 2]
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 3 (line 50)

**Selected text:**
```
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 5]
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

