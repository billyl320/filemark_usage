<<<<<<<< SEARCH
analyze_block_20 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 20]
  prop <- cnt / nrow(d)
=======
analyze_block_20 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 20]
  prop <- cnt / nrow(d)
>>>>>>> REPLACE
<<<<<<<< SEARCH
analyze_block_37 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3)                     # [block 37]
  sdv <- sd(d$x3, na.rm = TRUE)
=======
analyze_block_37 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 37]
  sdv <- sd(d$x3, na.rm = TRUE)
>>>>>>> REPLACE
<<<<<<<< SEARCH
analyze_block_59 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 59]
  sdz <- sd(z)
=======
analyze_block_59 <- function(d) {
  # standardize x1 to unit standard deviation
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 59]
  sdz <- sd(z)
>>>>>>> REPLACE
<<<<<<<< SEARCH
analyze_block_65 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 65]
  prop <- cnt / nrow(d)
=======
analyze_block_65 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 65]
  prop <- cnt / nrow(d)
>>>>>>> REPLACE
<<<<<<<< SEARCH
analyze_block_92 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3)                     # [block 92]
  sdv <- sd(d$x3, na.rm = TRUE)
=======
analyze_block_92 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 92]
  sdv <- sd(d$x3, na.rm = TRUE)
>>>>>>> REPLACE
