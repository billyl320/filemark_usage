<<<<<<< SEARCH
analyze_block_30 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 30]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_30 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 30]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE

<<<<<<< SEARCH
analyze_block_42 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3)                     # [block 42]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
=======
analyze_block_42 <- function(d) {
  # average of x3, which contains missing values
  mu <- mean(d$x3, na.rm = TRUE)       # [block 42]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
>>>>>>> REPLACE

<<<<<<< SEARCH
analyze_block_45 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 0)                 # [block 45]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
=======
analyze_block_45 <- function(d) {
  # how many observations have x1 greater than 1
  cnt <- sum(d$x1 > 1)                 # [block 45]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}
>>>>>>> REPLACE

<<<<<<< SEARCH
analyze_block_48 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, median)       # [block 48]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
=======
analyze_block_48 <- function(d) {
  # group-wise summary of y by factor g
  gm <- tapply(d$y, d$g, mean)         # [block 48]
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
>>>>>>> REPLACE
