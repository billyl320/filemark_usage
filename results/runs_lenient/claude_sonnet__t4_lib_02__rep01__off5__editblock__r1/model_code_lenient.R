```r
<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 9]
=======
  cnt <- sum(d$x1 > 0)                 # [block 9]
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_10 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 10]
=======
analyze_block_10 <- function(d) {
  # count of x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 10]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

analyze_block_10b_unused <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)       # [block 10]
>>>>>>> REPLACE
```

Wait, I need to reconsider — that approach is wrong since it changes block 10's purpose entirely rather than fixing the actual bug described. Let me redo this properly based on the real requested changes.

```r
<<<<<<< SEARCH
analyze_block_9 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 9]
=======
analyze_block_9 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 9]
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_13 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 13]
=======
analyze_block_13 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 13]
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_12 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, median)       # [block 12]
=======
analyze_block_12 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 12]
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_15 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)            # [block 15]
=======
analyze_block_15 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 15]
>>>>>>> REPLACE
```
