<<<<<<< analyze_block_6 <- function(d) {
=======
analyze_block_6 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)       # [block 6]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
>>>>>>> REPLACE

<<<<<<< analyze_block_26 <- function(d) {
=======
analyze_block_26 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)       # [block 26]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
>>>>>>> REPLACE

<<<<<<< analyze_block_39 <- function(d) {
=======
analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 39]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE

<<<<<<< analyze_block_54 <- function(d) {
=======
analyze_block_54 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 54]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE
