analyze_block_12 <- function(d) {
  # linear model
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_15 <- function(d) {
  # standardize x1
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

analyze_block_18 <- function(d) {
  # average of x3
  mu <- mean(d$x3, na.rm = TRUE)
  list(mu = mu)
}
