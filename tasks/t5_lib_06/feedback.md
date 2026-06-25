# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t5_lib_06/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 24)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 1]
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 2 (line 177)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 20]
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 3 (line 242)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 28]
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 4 (line 314)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 37]
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

