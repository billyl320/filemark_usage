<<<<<<< SEARCH
analyze_block_5 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, median)
=======
analyze_block_5 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
>>>>>>> REPLACE

<<<<<<< SEARCH
analyze_block_11 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / var(d$x1)
=======
analyze_block_11 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE

<<<<<<< SEARCH
analyze_block_33 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1, data = d)
=======
analyze_block_33 <- function(d) {
  # two-predictor linear model and its in-sample RMSE
  m <- lm(y ~ x1 + x2, data = d)
>>>>>>> REPLACE

<<<<<<< SEARCH
analyze_block_77 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)
=======
analyze_block_77 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)
>>>>>>> REPLACE

<<<<<<< SEARCH
analyze_block_86 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / var(d$x1)
=======
analyze_block_86 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
>>>>>>> REPLACE
