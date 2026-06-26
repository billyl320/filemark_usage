analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)      # [block 5]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}
