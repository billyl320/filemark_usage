# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_04/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 192)

**Selected text:**
```
analyze_block_6 <- function(d) {
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 2 (line 240)

**Selected text:**
```
analyze_block_12 <- function(d) {
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 3 (line 417)

**Selected text:**
```
analyze_block_34 <- function(d) {
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 4 (line 767)

**Selected text:**
```
analyze_block_78 <- function(d) {
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 5 (line 840)

**Selected text:**
```
analyze_block_87 <- function(d) {
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

