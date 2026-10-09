# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t5_lib_02/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 249)

**Selected text:**
```
list(cnt = cnt, prop = prop)
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 2 (line 347)

**Selected text:**
```
list(mu = mu, sdv = sdv, rng = rng)
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

## Comment 3 (line 369)

**Selected text:**
```
list(cnt = cnt, prop = prop)
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 4 (line 394)

**Selected text:**
```
list(gm = gm, counts = counts)
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

