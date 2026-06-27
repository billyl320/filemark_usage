# ... (previous code)
analyze_block_5 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}
# ... (rest of code)
