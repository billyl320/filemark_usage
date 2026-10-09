# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t4_lib_03/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 50)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 5]
```

**Feedback:** Compute the mean of x3 with na.rm = TRUE so it is not NA.

---

## Comment 2 (line 58)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 6]
```

**Feedback:** Compute group means of y by g (mean, not median).

---

## Comment 3 (line 80)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 9]
```

**Feedback:** Include x2 in the linear model (y ~ x1 + x2) for this block.

---

## Comment 4 (line 105)

**Selected text:**
```
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 12]
```

**Feedback:** Standardize x1 by dividing by sd(x1) (so sdz == 1).

---

