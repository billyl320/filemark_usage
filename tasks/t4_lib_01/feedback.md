# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t4_lib_01/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 36)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 3]
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 2 (line 68)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 7]
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

## Comment 3 (line 131)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 15]
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 4 (line 138)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 16]
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

