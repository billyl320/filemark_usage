# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t3_lib_01/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 36)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 3]
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 2 (line 43)

**Selected text:**
```
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 4]
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 3 (line 51)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 5]
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

