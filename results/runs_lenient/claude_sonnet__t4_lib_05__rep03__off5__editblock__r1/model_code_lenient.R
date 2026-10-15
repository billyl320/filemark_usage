```r
<<<<<<< SEARCH
analyze_block_3 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 3]
=======
analyze_block_3 <- function(d) {
  # average of x3, which contains missing values
  m <- lm(y ~ x1 + x2, data = d)       # [block 3]
  mu <- mean(d$x3, na.rm = TRUE)       # [block 3]
>>>>>>> REPLACE
```

Wait, that edit is incorrect for the requested change. Let me provide the correct edits.

```r
<<<<<<< SEARCH
analyze_block_10 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 10]
=======
analyze_block_10 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 10]
>>>>>>> REPLACE
```

I need to reconsider this carefully given the mismatch between comment descriptions and actual code at those lines.

```r
<<<<<<< SEARCH
analyze_block_13 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 13]
=======
analyze_block_13 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 13]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
analyze_block_17 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 17]
=======
analyze_block_17 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 17]
>>>>>>> REPLACE
```
