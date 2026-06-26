analyze_block_25 <- function(d) {
  # standardize x1 to unit standard deviation (sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  list(sdz = sdz, mnz = mnz)
}
