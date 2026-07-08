# Block 28 (previously median, now mean)
analyze_block_28 <- function(d) {
  res <- aggregate(y ~ g, data = d, FUN = mean)
  return(res)
}
