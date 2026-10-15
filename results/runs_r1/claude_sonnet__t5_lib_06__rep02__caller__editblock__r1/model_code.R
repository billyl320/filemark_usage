<<<<<<< SEARCH
analyze_block_1 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)            # [block 1]
=======
analyze_block_1 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 1]
>>>>>>> REPLACE

<<<<<<< SEARCH
analyze_block_20 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 20]
=======
analyze_block_20 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 20]
>>>>>>> REPLACE

<<<<<<< SEARCH
analyze_block_28 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, median)       # [block 28]
=======
analyze_block_28 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 28]
>>>>>>> REPLACE

<<<<<<< SEARCH
analyze_block_37 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3)                     # [block 37]
=======
analyze_block_37 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 37]
>>>>>>> REPLACE
