analyze_block_1 <- function(d) {
  # Group means of y by g
  gm_y_by_g <- tapply(d$y, d$g, mean)
  
  return(gm_y_by_g)
}
