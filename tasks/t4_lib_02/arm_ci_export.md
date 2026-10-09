# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t4_lib_02/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 81)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 9]
```

**Feedback:** Count observations with x1 > 1 (not > 0).

---

## Comment 2 (line 106)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 12]
```

**Feedback:** Compute group means of y by g (mean, not median).

---

## Comment 3 (line 113)

**Selected text:**
```
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 13]
```

**Feedback:** Standardize x1 by dividing by sd(x1) (so sdz == 1).

---

## Comment 4 (line 128)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 15]
```

**Feedback:** Include x2 in the linear model (y ~ x1 + x2) for this block.

---

