# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t5_lib_06/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 24)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 1]
```

**Feedback:** Include x2 in the linear model (y ~ x1 + x2) for this block.

---

## Comment 2 (line 177)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 20]
```

**Feedback:** Count observations with x1 > 1 (not > 0).

---

## Comment 3 (line 242)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 28]
```

**Feedback:** Compute group means of y by g (mean, not median).

---

## Comment 4 (line 314)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 37]
```

**Feedback:** Compute the mean of x3 with na.rm = TRUE so it is not NA.

---

