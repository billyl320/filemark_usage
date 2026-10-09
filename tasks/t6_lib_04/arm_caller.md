# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_04/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 920)

**Selected text:**
```
res_5 <- analyze_block_5(d)
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 2 (line 926)

**Selected text:**
```
res_11 <- analyze_block_11(d)
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 3 (line 948)

**Selected text:**
```
res_33 <- analyze_block_33(d)
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 4 (line 992)

**Selected text:**
```
res_77 <- analyze_block_77(d)
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 5 (line 1001)

**Selected text:**
```
res_86 <- analyze_block_86(d)
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

