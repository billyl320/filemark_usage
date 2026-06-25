# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_01/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 427)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 35]
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 2 (line 532)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 48]
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 3 (line 714)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 71]
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 4 (line 779)

**Selected text:**
```
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 79]
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 5 (line 844)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 87]
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

