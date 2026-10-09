# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_01/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 432)

**Selected text:**
```
analyze_block_36 <- function(d) {
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 2 (line 537)

**Selected text:**
```
analyze_block_49 <- function(d) {
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 3 (line 722)

**Selected text:**
```
analyze_block_72 <- function(d) {
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 4 (line 785)

**Selected text:**
```
analyze_block_80 <- function(d) {
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 5 (line 850)

**Selected text:**
```
analyze_block_88 <- function(d) {
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

