<<<<<<<< SEARCH
analyze_block_5 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3)                     # [block 5]
  sdv <- sd(d$x3, na.rm = TRUE)
=======
analyze_block_5 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 5]
  sdv <- sd(d$x3, na.rm = TRUE)
>>>>>> REPLACE

<<<<<<<< SEARCH
analyze_block_25 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3)                     # [block 25]
  sdv <- sd(d$x3, na.rm = TRUE)
=======
analyze_block_25 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 25]
  sdv <- sd(d$x3, na.rm = TRUE)
>>>>>> REPLACE

<<<<<<<< SEARCH
analyze_block_38 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 38]
  prop <- cnt / nrow(d)
=======
analyze_block_38 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 38]
  prop <- cnt / nrow(d)
>>>>>> REPLACE

<<<<<<<< SEARCH
analyze_block_53 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 53]
  prop <- cnt / nrow(d)
=======
analyze_block_53 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 53]
  prop <- cnt / nrow(d)
>>>>>> REPLACE
