analyze_block_16 <- function(d) {
  z <- d$x1 / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}
