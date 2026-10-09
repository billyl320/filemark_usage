# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t4_lib_05/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 25)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 2]
```

**Feedback:** Include x2 in the linear model (y ~ x1 + x2) for this block.

---

## Comment 2 (line 83)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 9]
```

**Feedback:** Compute group means of y by g (mean, not median).

---

## Comment 3 (line 105)

**Selected text:**
```
m <- lm(y ~ x1, data = d)            # [block 12]
```

**Feedback:** Include x2 in the linear model (y ~ x1 + x2) for this block.

---

## Comment 4 (line 138)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 16]
```

**Feedback:** Count observations with x1 > 1 (not > 0).

---

