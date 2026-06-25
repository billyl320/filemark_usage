# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t5_lib_01/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 137)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 15]
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 2 (line 202)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 23]
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 3 (line 297)

**Selected text:**
```
cnt <- sum(d$x1 > 0)                 # [block 35]
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 4 (line 402)

**Selected text:**
```
gm <- tapply(d$y, d$g, median)       # [block 48]
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

