# ... [Previous code for make_data and other blocks remains unchanged] ...

# Block 22 updated: Include x2 in the linear model
analyze_block_22 <- function(d) {
  # Include x2 in the model
  model <- lm(y ~ x1 + x2, data = d)
  return(summary(model)$r.squared)
}

# ... [Blocks 23 through 47 remain unchanged] ...

# Block 48 updated: Compute mean of x3 with na.rm = TRUE
analyze_block_48 <- function(d) {
  # Compute mean of x3 with na.rm = TRUE
  return(mean(d$x3, na.rm = TRUE))
}

# ... [Blocks 49 through 54 remain unchanged] ...

# Block 55 updated: Standardize x1 such that sdz == 1
analyze_block_55 <- function(d) {
  # Standardize x1 so that the resulting scale has sdz == 1
  # (This is achieved by dividing by the standard deviation)
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(sd(z_x1))
}

# ... [Rest of the script remains unchanged] ...
