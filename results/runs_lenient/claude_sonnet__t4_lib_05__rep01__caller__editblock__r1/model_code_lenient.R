```r
<<<<<<< SEARCH
analyze_block_2 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)            # [block 2]
=======
analyze_block_2 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 2]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
analyze_block_9 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, median)       # [block 9]
=======
analyze_block_9 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 9]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
analyze_block_12 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)            # [block 12]
=======
analyze_block_12 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 12]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
analyze_block_16 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 16]
=======
analyze_block_16 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 16]
>>>>>>> REPLACE
```
