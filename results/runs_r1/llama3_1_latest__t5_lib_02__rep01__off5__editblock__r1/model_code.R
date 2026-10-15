# <--- [block 29] --->
<<<<<<< analyze_block_30 <- function(d) {
=======
analyze_block_30 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE

# <--- [block 42] --->
<<<<<<< analyze_block_42 <- function(d) {
=======
analyze_block_42 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
>>>>>>> REPLACE

# <--- [block 45] --->
<<<<<<< analyze_block_45 <- function(d) {
=======
analyze_block_45 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE

# <--- [block 47] --->
<<<<<<< analyze_block_48 <- function(d) {
=======
analyze_block_48 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> REPLACE
