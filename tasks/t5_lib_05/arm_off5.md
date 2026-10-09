# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t5_lib_05/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 39)

**Selected text:**
```
analyze_block_3 <- function(d) {
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 2 (line 222)

**Selected text:**
```
analyze_block_26 <- function(d) {
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 3 (line 407)

**Selected text:**
```
analyze_block_49 <- function(d) {
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

## Comment 4 (line 422)

**Selected text:**
```
analyze_block_51 <- function(d) {
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

