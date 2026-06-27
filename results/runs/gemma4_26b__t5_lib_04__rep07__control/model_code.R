# ... (previous blocks 1-21 remain unchanged)

# Updated block 22: Standardize x1 (dividing by sd(x1) instead of subtracting mean)
analyze_block_22 <- function(d) {
  z_x1 <- d$x1 / sd(d$x1)
  return(z_x1)
}

# ... (blocks 23-50 remain unchanged)

# Updated block 51: Include x2 in the linear model
analyze_block_51 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  return(summary(model))
}

# ... (blocks 52-54 remain unchanged)

# Updated block 55: Count observations where x1 > 1
analyze_block_55 <- function(d) {
  count <- sum(d$x1 > 1)
  return(count)
}

# ... (rest of the script)
