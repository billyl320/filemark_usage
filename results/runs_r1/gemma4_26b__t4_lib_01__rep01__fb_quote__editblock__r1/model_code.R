<<<<<<< SEARCH
analyze_block_3 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$arg, median)       # [block 3]
  counts <- table(d$g)
=======
analyze_block_3 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)       # [block 3]
  counts <- table(d$g)
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_7 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3)                     # [block 7]
  sdv <- sd(d$x3, na.rm = TRUE)
=======
analyze_block_7 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 7]
  sdv <- sd(d$x3, na.rm = TRUE)
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_15 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 15]
  prop <- cnt / nrow(d)
=======
analyze_block_15 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 15]
  prop <- cnt / nrow(d)
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_16 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)            # [block 16]
  preds <- predict(m)
=======
analyze_block_16 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)            # [block 16]
  preds <- predict(m)
>>>>>>> REPLACE
