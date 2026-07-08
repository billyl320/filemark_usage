# ... [Previous code remains unchanged] ...

# Block 21: Updated to include x2 in the linear model
analyze_block_21 <- function(d) {
  # Included x2 in the model
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m)$r.squared)
}

# ... [Blocks 22-47 remain unchanged] ...

# Block 48: Updated to use sd(x1) for standardization
analyze_block_48 <- function(d) {
  # Standardizing by sd(x1) instead of var(x1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}

# ... [Remaining code remains unchanged] ...
