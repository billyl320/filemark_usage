# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t5_lib_06/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 32)

**Selected text:**
```
analyze_block_2 <- function(d) {
```

**Feedback:** This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors.

---

## Comment 2 (line 182)

**Selected text:**
```
analyze_block_21 <- function(d) {
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 3 (line 247)

**Selected text:**
```
analyze_block_29 <- function(d) {
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

## Comment 4 (line 320)

**Selected text:**
```
analyze_block_38 <- function(d) {
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

