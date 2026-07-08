# ... [Previous blocks 1-21 remain unchanged] ...

# Block 22: Updated to divide by sd(x1) instead of standardizing (z-score)
# Original: z = (x - mean)/sd
# New: z = x/sd
analyze_block_22 <- function(d) {
  z <- d$x1 / sd(d$x1)
  return(z)
}

# ... [Blocks 23-30 remain unchanged] ...

# Block 31: Updated to count x1 > 1 instead of x1 > 0
analyze_block_31 <- function(d) {
  count <- sum(d$x1 > 1)
  return(count)
}

# ... [Blocks 32-35 remain unchanged] ...

# Block 36: Updated to include x2 in the linear model
analyze_block_36 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2)
  return(summary(model))
}

# ... [Blocks 37-54 remain unchanged] ...
