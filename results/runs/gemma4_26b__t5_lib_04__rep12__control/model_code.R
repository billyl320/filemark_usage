# ... (previous blocks 1-20)

# Updated block 21: Standardize x1 (dividing by sd)
analyze_block_21 <- function(d) {
  x1_scaled <- d$x1 / sd(d$x1)
  return(x1_scaled)
}

# ... (blocks 22-50)

# Updated block 51: Include x2 in the linear model
analyze_block_51 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  return(summary(model))
}

# ... (remaining blocks)
