<<<<<< SEARCH
analyze_block_9 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 9]
  prop <- cnt / nrow(d)
=======
analyze_block_9 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 9]
  prop <- cnt / nrow(d)
>>>>>>> REPLACE
<<<<<< SEARCH
analyze_block_12 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, median)       # [block 12]
  counts <- table(d$g)
=======
analyze_block_12 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)       # [block 12]
  counts <- table(d$g)
>>>>>>> REPLACE
<<<<<< SEARCH
analyze_block_13 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 13]
  sdz <- sd(z)
=======
analyze_block_13 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 13]
  sdz <- sd(z)
>>>>>>> REPLACE
<<<<<< SEARCH
analyze_block_15 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)            # [block 15]
  preds <- predict(m)
=======
analyze_block_15 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)            # [block 15]
  preds <- predict(m)
>>>>>>> REPLACE
