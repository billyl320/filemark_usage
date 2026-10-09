# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t4_lib_06/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 165)

**Selected text:**
```
res_1 <- analyze_block_1(d)
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 2 (line 169)

**Selected text:**
```
res_5 <- analyze_block_5(d)
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 3 (line 170)

**Selected text:**
```
res_6 <- analyze_block_6(d)
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 4 (line 171)

**Selected text:**
```
res_7 <- analyze_block_7(d)
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

