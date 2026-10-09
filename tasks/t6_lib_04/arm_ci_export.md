# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_04/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 187)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 5]
```

**Feedback:** Compute group means of y by g (mean, not median).

---

## Comment 2 (line 234)

**Selected text:**
```
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 11]
```

**Feedback:** Standardize x1 by dividing by sd(x1) (so sdz == 1).

---

## Comment 3 (line 409)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 33]
```

**Feedback:** Include x2 in the linear model (y ~ x1 + x2) for this block.

---

## Comment 4 (line 762)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 77]
```

**Feedback:** Count observations with x1 > 1 (not > 0).

---

## Comment 5 (line 834)

**Selected text:**
```
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 86]
```

**Feedback:** Standardize x1 by dividing by sd(x1) (so sdz == 1).

---

