# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t3_lib_04/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 26)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 2]
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 2 (line 33)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 3]
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 3 (line 43)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 4]
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

