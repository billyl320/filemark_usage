<<<<<<< SEARCH
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 11]
=======
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 11]
>>>>>>> REPLACE

<<<<<<< SEARCH
analyze_block_13 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)            # [block 13]
=======
analyze_block_13 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 13]
>>>>>>> REPLACE

<<<<<<< SEARCH
  cnt <- sum(d$x1 > 0)                 # [block 22]
=======
  cnt <- sum(d$x1 > 1)                 # [block 22]
>>>>>>> REPLACE

<<<<<<< SEARCH
analyze_block_33 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)            # [block 33]
=======
analyze_block_33 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)       # [block 33]
>>>>>>> REPLACE
