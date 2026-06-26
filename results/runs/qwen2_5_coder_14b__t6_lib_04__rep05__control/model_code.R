analyze_block_1 <- function(d) {
  res <- tapply(d$y, d$g, mean)
  return(res)
}
