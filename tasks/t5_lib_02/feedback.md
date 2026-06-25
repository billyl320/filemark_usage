# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t5_lib_02/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 247)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 29]
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 2 (line 344)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 41]
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

## Comment 3 (line 367)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 44]
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 4 (line 392)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 47]
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

