analyze_block_57 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  res <- list(sdz = 1, mnz = mean(z))
  return(res)
}
