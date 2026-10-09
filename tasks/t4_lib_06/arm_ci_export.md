# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t4_lib_06/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 18)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 1]
```

**Feedback:** Include x2 in the linear model (y ~ x1 + x2) for this block.

---

## Comment 2 (line 51)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 5]
```

**Feedback:** Count observations with x1 > 1 (not > 0).

---

## Comment 3 (line 58)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 6]
```

**Feedback:** Include x2 in the linear model (y ~ x1 + x2) for this block.

---

## Comment 4 (line 68)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 7]
```

**Feedback:** Compute the mean of x3 with na.rm = TRUE so it is not NA.

---

