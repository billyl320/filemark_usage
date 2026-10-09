# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_02/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 935)

**Selected text:**
```
res_20 <- analyze_block_20(d)
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 2 (line 944)

**Selected text:**
```
res_29 <- analyze_block_29(d)
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 3 (line 954)

**Selected text:**
```
res_39 <- analyze_block_39(d)
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 4 (line 962)

**Selected text:**
```
res_47 <- analyze_block_47(d)
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 5 (line 976)

**Selected text:**
```
res_61 <- analyze_block_61(d)
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

