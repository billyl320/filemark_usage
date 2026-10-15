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
analyze_block_29 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 29]
=======
analyze_block_29 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 29]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
analyze_block_39 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 39]
=======
analyze_block_39 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 39]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
analyze_block_47 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, median)       # [block 47]
=======
analyze_block_47 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 47]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
analyze_block_61 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3)                     # [block 61]
=======
analyze_block_61 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 61]
>>>>>>> REPLACE
```
