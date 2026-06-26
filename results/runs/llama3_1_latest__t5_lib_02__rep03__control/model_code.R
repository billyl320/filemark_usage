# Analyze block 14: count observations with x1 > 1
analyze_block_14 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# Analyze block 41: compute mean of x3 with na.rm = TRUE
analyze_block_41 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# Analyze block 44: count observations with x1 > 1
analyze_block_44 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# Analyze block 12: compute group means of y by g (mean, not median)
analyze_block_12 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  list(gm = gm, counts = counts)
}
