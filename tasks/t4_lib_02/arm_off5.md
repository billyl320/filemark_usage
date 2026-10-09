# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t4_lib_02/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 86)

**Selected text:**
```
analyze_block_10 <- function(d) {
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 2 (line 111)

**Selected text:**
```
analyze_block_13 <- function(d) {
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 3 (line 119)

**Selected text:**
```
analyze_block_14 <- function(d) {
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 4 (line 136)

**Selected text:**
```
analyze_block_16 <- function(d) {
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

