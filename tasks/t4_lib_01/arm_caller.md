# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t4_lib_01/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 167)

**Selected text:**
```
res_3 <- analyze_block_3(d)
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 2 (line 171)

**Selected text:**
```
res_7 <- analyze_block_7(d)
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

## Comment 3 (line 179)

**Selected text:**
```
res_15 <- analyze_block_15(d)
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 4 (line 180)

**Selected text:**
```
res_16 <- analyze_block_16(d)
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

