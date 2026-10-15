<<<<<<< SEARCH
analyze_block_2 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)            # [block 2]
  preds <- predict(m)
=======
analyze_block_2 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 2]
  preds <- predict(m)
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_25 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 25]
  sdz <- sd(z)
=======
analyze_block_25 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  sdz <- sd(z)
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_48 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3)                     # [block 48]
  sdv <- sd(d$x3, na.rm = TRUE)
=======
analyze_block_48 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 48]
  sdv <- sd(d$x3, na.rm = TRUE)
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_50 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 50]
  sdz <- sd(z)
=======
analyze_block_50 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  sdz <- sd(z)
>>>>>>> REPLACE
