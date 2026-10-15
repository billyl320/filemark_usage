Confirmed the exact targets: block 20 (missing x2), blocks 29 and 39 (wrong threshold), block 47 (median instead of mean), block 61 (missing na.rm). Now producing unique edit blocks using the `# [block N]` markers for uniqueness.

```r
<<<<<<< SEARCH
analyze_block_20 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)            # [block 20]
=======
analyze_block_20 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 20]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 29]
=======
  cnt <- sum(d$x1 > 1)                 # [block 29]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 39]
=======
  cnt <- sum(d$x1 > 1)                 # [block 39]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  gm <- tapply(d$y, d$g, median)       # [block 47]
=======
  gm <- tapply(d$y, d$g, mean)         # [block 47]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
  mu <- mean(d$x3)                     # [block 61]
=======
  mu <- mean(d$x3, na.rm = TRUE)       # [block 61]
>>>>>>> REPLACE
```
