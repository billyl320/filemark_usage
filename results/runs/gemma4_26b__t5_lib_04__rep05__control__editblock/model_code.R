# ... (previous blocks 1-11)

# Updated Block 12: Standardize x1 (divide by sd)
analyze_block_12 <- function(d) {
  x1_std <- d$x1 / sd(d$x1)
  return(x1_std)
}

# ... (blocks 13-21)

# Updated Block 22: Count x1 > 1 (instead of x1 > 0)
analyze_block_22 <- function(d) {
  count <- sum(d$x1 > 1)
  return(count)
}

# ... (blocks 23-31)

# Updated Block 32: Include x2 in the linear model
analyze_block_32 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2)
  return(summary(model))
}

# ... (blocks 33-55)
