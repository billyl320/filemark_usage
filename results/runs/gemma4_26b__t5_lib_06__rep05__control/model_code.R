# Change from: y ~ x1
# To:
analyze_block_28 <- function(d) {
  model <- lm(y ~ x1, data = d) # This was the old version
  # The updated version:
  model <- lm(y ~ x1 + x2, data = d) 
  return(model)
}
