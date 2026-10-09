# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t5_lib_02/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 247)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 29]
```

**Feedback:** Count observations with x1 > 1 (not > 0).

---

## Comment 2 (line 344)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 41]
```

**Feedback:** Compute the mean of x3 with na.rm = TRUE so it is not NA.

---

## Comment 3 (line 367)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 44]
```

**Feedback:** Count observations with x1 > 1 (not > 0).

---

## Comment 4 (line 392)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 47]
```

**Feedback:** Compute group means of y by g (mean, not median).

---

