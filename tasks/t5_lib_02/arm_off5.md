# Feedback: seed.R
File: `/home/billy/Documents/Projects/research/filemark_usage/tasks/t5_lib_02/seed.R`
Exported: deterministic (generated)

---

## Comment 1 (line 252)

**Selected text:**
```
analyze_block_30 <- function(d) {
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 2 (line 350)

**Selected text:**
```
analyze_block_42 <- function(d) {
```

**Feedback:** x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.

---

## Comment 3 (line 372)

**Selected text:**
```
analyze_block_45 <- function(d) {
```

**Feedback:** The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).

---

## Comment 4 (line 397)

**Selected text:**
```
analyze_block_48 <- function(d) {
```

**Feedback:** This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).

---

