# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_01/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 427)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 35]
```

**Feedback:** Count observations with x1 > 1 (not > 0).

---

## Comment 2 (line 532)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 48]
```

**Feedback:** Compute group means of y by g (mean, not median).

---

## Comment 3 (line 714)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 71]
```

**Feedback:** Include x2 in the linear model (y ~ x1 + x2) for this block.

---

## Comment 4 (line 779)

**Selected text:**
```
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 79]
```

**Feedback:** Standardize x1 by dividing by sd(x1) (so sdz == 1).

---

## Comment 5 (line 844)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 87]
```

**Feedback:** Compute the mean of x3 with na.rm = TRUE so it is not NA.

---

