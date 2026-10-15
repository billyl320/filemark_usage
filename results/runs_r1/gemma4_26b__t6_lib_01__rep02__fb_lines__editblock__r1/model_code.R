<<<<<<< SEARCH
analyze_block_35 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 35]
  prop <- cnt / nrow(d)
=======
analyze_block_35 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 35]
  prop <- cnt / nrow(d)
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_48 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, median)       # [block 48]
  counts <- table(d$g)
=======
analyze_block_48 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 48]
  counts <- table(d$g)
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_71 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)            # [block 71]
  preds <- predict(m)
=======
analyze_block_71 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 71]
  preds <- predict(m)
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_79 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 79]
  sdz <- sd(z)
=======
analyze_block_79 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 79]
  sdz <- sd(z)
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_87 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3)                     # [block 87]
  sdv <- sd(d$x3, na.rm = TRUE)
=======
analyze_block_87 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 87]
  sdv <- sd(d$x3, na.rm = TRUE)
>>>>>>> REPLACE
