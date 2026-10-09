# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_02/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 304)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 20]
```

**Feedback:** Include x2 in the linear model (y ~ x1 + x2) for this block.

---

## Comment 2 (line 377)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 29]
```

**Feedback:** Count observations with x1 > 1 (not > 0).

---

## Comment 3 (line 457)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 39]
```

**Feedback:** Count observations with x1 > 1 (not > 0).

---

## Comment 4 (line 522)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 47]
```

**Feedback:** Compute group means of y by g (mean, not median).

---

## Comment 5 (line 634)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 61]
```

**Feedback:** Compute the mean of x3 with na.rm = TRUE so it is not NA.

---

