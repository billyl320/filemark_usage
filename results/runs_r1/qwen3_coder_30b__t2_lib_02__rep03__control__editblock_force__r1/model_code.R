<<<<<<< SEARCH
analyze_block_2 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, median)       # [block 2]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
=======
analyze_block_2 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)       # [block 2]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> REPLACE
>>>>>>> REPLACE
<<<<<<< SEARCH
analyze_block_1 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3)                     # [block 1]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
=======
analyze_block_1 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 1]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
>>>>>>> REPLACE
