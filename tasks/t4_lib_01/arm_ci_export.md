# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t4_lib_01/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 36)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 3]
```

**Feedback:** Compute group means of y by g (mean, not median).

---

## Comment 2 (line 68)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 7]
```

**Feedback:** Compute the mean of x3 with na.rm = TRUE so it is not NA.

---

## Comment 3 (line 131)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 15]
```

**Feedback:** Count observations with x1 > 1 (not > 0).

---

## Comment 4 (line 138)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 16]
```

**Feedback:** Include x2 in the linear model (y ~ x1 + x2) for this block.

---

