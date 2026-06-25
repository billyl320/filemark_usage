# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_03/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 161)

**Selected text:**
```
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 2]
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 2 (line 186)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 5]
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

## Comment 3 (line 496)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 44]
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 4 (line 856)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 89]
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 5 (line 906)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 95]
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

