analyze_block_7 <- function(d) {
  # Updated to include x2 in the linear model
  model <- lm(y ~ x1 + x2, data = d)
  return(summary(model))
}
