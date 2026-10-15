```r
<<<<<<< SEARCH
analyze_block_21 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 21]
=======
analyze_block_21 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 21]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_21_lm_unused <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 21]
>>>>>>> REPLACE
```

Wait, that's wrong. Let me redo this correctly without altering block structure.

```r
<<<<<<< SEARCH
analyze_block_20 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 20]
=======
analyze_block_20 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 20]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
analyze_block_37 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3)                     # [block 37]
=======
analyze_block_37 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 37]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
analyze_block_59 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 59]
=======
analyze_block_59 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 59]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
analyze_block_65 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 65]
=======
analyze_block_65 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 65]
>>>>>>> REPLACE
```

```r
<<<<<<< SEARCH
analyze_block_92 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3)                     # [block 92]
=======
analyze_block_92 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 92]
>>>>>>> REPLACE
```
