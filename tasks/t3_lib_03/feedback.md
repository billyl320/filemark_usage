# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t3_lib_03/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 18)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 1]
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 2 (line 25)

**Selected text:**
```
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 2]
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 3 (line 50)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 5]
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

