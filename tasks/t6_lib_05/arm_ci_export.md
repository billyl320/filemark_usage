# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_05/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 161)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 2]
```

**Feedback:** Include x2 in the linear model (y ~ x1 + x2) for this block.

---

## Comment 2 (line 346)

**Selected text:**
```
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
```

**Feedback:** Standardize x1 by dividing by sd(x1) (so sdz == 1).

---

## Comment 3 (line 546)

**Selected text:**
```
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 50]
```

**Feedback:** Standardize x1 by dividing by sd(x1) (so sdz == 1).

---

## Comment 4 (line 731)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 73]
```

**Feedback:** Compute the mean of x3 with na.rm = TRUE so it is not NA.

---

## Comment 5 (line 754)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 76]
```

**Feedback:** Count observations with x1 > 1 (not > 0).

---

