# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t5_lib_06/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 466)

**Selected text:**
```
res_1 <- analyze_block_1(d)
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 2 (line 485)

**Selected text:**
```
res_20 <- analyze_block_20(d)
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 3 (line 493)

**Selected text:**
```
res_28 <- analyze_block_28(d)
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 4 (line 502)

**Selected text:**
```
res_37 <- analyze_block_37(d)
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

