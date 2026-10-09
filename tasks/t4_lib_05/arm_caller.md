# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t4_lib_05/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 166)

**Selected text:**
```
res_2 <- analyze_block_2(d)
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 2 (line 173)

**Selected text:**
```
res_9 <- analyze_block_9(d)
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 3 (line 176)

**Selected text:**
```
res_12 <- analyze_block_12(d)
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 4 (line 180)

**Selected text:**
```
res_16 <- analyze_block_16(d)
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

