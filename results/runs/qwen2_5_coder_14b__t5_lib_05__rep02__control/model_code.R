analyze_block_27 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  # Compute the mean of x3 with na.rm = TRUE
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  
  list(sdz = sdz, mnz = mnz, mu = mu, sdv = sdv, rng = rng)
}
