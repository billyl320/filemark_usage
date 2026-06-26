analyze_block_12 <- function(d) {
  # linear model with x2 and standardization of x1
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_13 <- function(d) {
  # mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

analyze_block_15 <- function(d) {
  # standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
