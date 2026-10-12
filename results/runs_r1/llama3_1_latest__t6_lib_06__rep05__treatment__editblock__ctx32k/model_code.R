<<<<<<< analyze_block_20
cnt <- sum(d$x1 > 0)                 # [block 20]
=======
cnt <- sum(d$x1 > 1)                 # [block 20]
>>>>>>> REPLACE

<<<<<<< analyze_block_37
mu <- mean(d$x3)
>>>>>>> REPLACE
analyze_block_37 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)       # [block 37]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

<<<<<<< analyze_block_59
z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block 59]
>>>>>>> REPLACE
analyze_block_59 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block 59]
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

<<<<<<< analyze_block_65
cnt <- sum(d$x1 > 0)                 # [block 65]
>>>>>>> REPLACE
analyze_block_65 <- function(d) {
  cnt <- sum(d$x1 > 1)                 # [block 65]
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

<<<<<<< analyze_block_92
mu <- mean(d$x3)
>>>>>>> REPLACE
analyze_block_92 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)       # [block 92]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
