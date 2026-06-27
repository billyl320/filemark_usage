# ... [Previous blocks 1-21 remain unchanged] ...

# Block 22 updated: Standardize x1 (divide by sd)
analyze_block_22 <- function(d) {
  x1_std <- d$x1 / sd(d$x1)
  return(x1_std)
}

# Block 23 updated: Include x2 in the linear model
analyze_block_23 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2)
  return(summary(model))
}

# Block 24 updated: Include x2 in the linear model
analyze_block_24 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2)
  return(summary(model))
}

# Block 25 updated: Count x1 > 1 (instead of x1 > 0)
analyze_block_25 <- function(d) {
  count <- sum(d$x1 > 1)
  return(count)
}

# ... [Blocks 26-55 remain unchanged] ...

# Re-assigning the updated functions to the driver logic
analyze_block_22 <- analyze_block_22 
analyze_block_23 <- analyze_block_23
analyze_block_24 <- analyze_block_24
analyze_block_25 <- analyze_block_25

# [The rest of the driver code remains the same]
