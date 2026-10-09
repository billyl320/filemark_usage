analyze_block_1 <- function(d) {
  res <- tapply(d$y, d$g, mean)
  return(res)
}
analyze_block_61 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  res <- list(z = z, mnz = mean(z), sdz = sd(z))
  return(res)
}
analyze_block_72 <- function(d) {
  cnt <- sum(d$x1 > 1)
  res <- list(cnt = cnt, prop = cnt / nrow(d))
  return(res)
}
