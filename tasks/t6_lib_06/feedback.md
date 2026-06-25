# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_06/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 307)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 20]
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 2 (line 444)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 37]
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

## Comment 3 (line 619)

**Selected text:**
```
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 59]
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 4 (line 667)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 65]
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 5 (line 884)

**Selected text:**
```
mu <- mean(d$x3)                     # [block 92]
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

