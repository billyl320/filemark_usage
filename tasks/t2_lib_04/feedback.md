# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t2_lib_04/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 18)

**Selected text:**
```
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 1]
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 2 (line 26)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 2]
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

