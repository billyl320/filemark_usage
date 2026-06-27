# ... (previous blocks 1-21 remain unchanged)

# Updated block 22: Standardize x1 (sd(x1) = 1)
analyze_block_22 <- function(d) {
  x1_scaled <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(list(x1_scaled = x1_scaled))
}

# ... (blocks 23-50 remain unchanged)

# Updated block 51: Include x2 in the linear model
analyze_block_51 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  return(summary(model))
}

# ... (rest of the script)
