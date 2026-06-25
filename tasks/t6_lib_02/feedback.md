# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_02/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 304)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 20]
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 2 (line 377)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 29]
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 3 (line 457)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 39]
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 4 (line 522)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 47]
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 5 (line 634)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 61]
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

