# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_06/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 307)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 20]
```

**Feedback:** Count observations with x1 > 1 (not > 0).

---

## Comment 2 (line 444)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 37]
```

**Feedback:** Compute the mean of x3 with na.rm = TRUE so it is not NA.

---

## Comment 3 (line 619)

**Selected text:**
```
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 59]
```

**Feedback:** Standardize x1 by dividing by sd(x1) (so sdz == 1).

---

## Comment 4 (line 667)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 65]
```

**Feedback:** Count observations with x1 > 1 (not > 0).

---

## Comment 5 (line 884)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 92]
```

**Feedback:** Compute the mean of x3 with na.rm = TRUE so it is not NA.

---

