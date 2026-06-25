# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t2_lib_02/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 18)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 1]
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

## Comment 2 (line 26)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 2]
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

