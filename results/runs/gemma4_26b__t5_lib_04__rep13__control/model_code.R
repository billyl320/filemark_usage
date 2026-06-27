# ... [previous blocks 1-21 remain unchanged] ...

# Block 22: Updated to divide by sd(x1) instead of standardizing (z-score)
# Note: Standardizing (z-score) usually implies (x - mean)/sd. 
# If you specifically want only division by sd:
analyze_block_22 <- function(d) {
  x_scaled <- d$x1 / sd(d$x1)
  return(x_scaled)
}
# (Assuming this was the logic intended for the "divide by sd" instruction)

# Block 23: Updated to include x2 in the model
analyze_block_23 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  return(summary(model))
}

# Block 24: Updated to include x2 in the model
analyze_block_24 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  return(summary(model))
}

# Block 25: Updated to count x1 > 1 instead of x1 > 0
analyze_block_25 <- function(d) {
  count <- sum(d$x1 > 1)
  return(count)
}

# Block 26: Updated to include x2 in the model
analyze_block_26 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  return(summary(model))
}

# ... [remaining blocks remain unchanged] ...
