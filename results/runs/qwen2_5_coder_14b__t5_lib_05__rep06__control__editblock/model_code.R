analyze_block_27 <- function(d) {
  # Linear model with x1 and x2
  m <- lm(y ~ x1 + x2, data = d)
  
  # Standardize x1
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  return(list(model = m, sdz = sdz, mnz = mnz))
}
