# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_03/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 161)

**Selected text:**
```
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 2]
```

**Feedback:** Standardize x1 by dividing by sd(x1) (so sdz == 1).

---

## Comment 2 (line 186)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 5]
```

**Feedback:** Compute the mean of x3 with na.rm = TRUE so it is not NA.

---

## Comment 3 (line 496)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 44]
```

**Feedback:** Include x2 in the linear model (y ~ x1 + x2) for this block.

---

## Comment 4 (line 856)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 89]
```

**Feedback:** Include x2 in the linear model (y ~ x1 + x2) for this block.

---

## Comment 5 (line 906)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 95]
```

**Feedback:** Compute the mean of x3 with na.rm = TRUE so it is not NA.

---

