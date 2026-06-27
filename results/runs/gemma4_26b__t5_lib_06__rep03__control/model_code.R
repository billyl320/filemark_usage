# --- Modified Blocks ---

# Block 28: Include x2 in the model
analyze_block_28 <- function(d) {
  # Previously: lm(y ~ x1, data = d)
  model <- lm(y ~ x1 + x2, data = d) 
  return(summary(model))
}

# Block 29: Change condition to x1 > 1
analyze_block_29 <- function(d) {
  # Previously: count x1 > 0
  count_val <- sum(d$x1 > 1)
  return(count_val)
}

# Block 30: Use mean instead of median for group means
analyze_block_30 <- function(d) {
  # Previously: aggregate(y ~ g, data = d, FUN = median)
  group_means <- aggregate(y ~ g, data = d, FUN = mean)
  return(group_means)
}

# Block 37: Ensure na.rm = TRUE for mean of x3
analyze_block_37 <- function(d) {
  # Previously: mean(d$x3)
  mean_x3 <- mean(d$x3, na.rm = TRUE)
  return(mean_x3)
}
