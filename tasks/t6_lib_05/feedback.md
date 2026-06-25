# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_05/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 161)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 2]
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 2 (line 346)

**Selected text:**
```
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 3 (line 546)

**Selected text:**
```
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 50]
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 4 (line 731)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 73]
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

## Comment 5 (line 754)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 76]
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

