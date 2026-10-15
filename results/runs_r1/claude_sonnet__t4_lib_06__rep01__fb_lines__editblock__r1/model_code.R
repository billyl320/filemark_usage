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
  cnt <- sum(d$x1 > 0)                 # [block 5]
=======
  cnt <- sum(d$x1 > 1)                 # [block 5]
>>>>>>> REPLACE

<<<<<<< SEARCH
analyze_block_6 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)            # [block 6]
=======
analyze_block_6 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 6]
>>>>>>> REPLACE

<<<<<<< SEARCH
  mu <- mean(d$x3)                     # [block 7]
=======
  mu <- mean(d$x3, na.rm = TRUE)       # [block 7]
>>>>>>> REPLACE
