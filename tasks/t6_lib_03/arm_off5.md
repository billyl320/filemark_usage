# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t6_lib_03/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 167)

**Selected text:**
```
analyze_block_3 <- function(d) {
```

**Feedback:** Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.

---

## Comment 2 (line 192)

**Selected text:**
```
analyze_block_6 <- function(d) {
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

## Comment 3 (line 504)

**Selected text:**
```
analyze_block_45 <- function(d) {
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 4 (line 864)

**Selected text:**
```
analyze_block_90 <- function(d) {
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 5 (line 913)

**Selected text:**
```
# ---- driver ----
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

