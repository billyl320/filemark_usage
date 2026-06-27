# ... [Previous blocks 1-21 remain unchanged] ...

# Block 22 modified: Standardize x1 (division by sd)
analyze_block_22 <- function(d) {
  x1_std <- d$x1 / sd(d$x1)
  return(x1_std)
}

# Block 23 modified: Include x2 in the model
analyze_block_23 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2)
  return(summary(model))
}

# Block 24 modified: Include x2 in the model
analyze_block_24 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2)
  return(summary(model))
}

# Block 25 modified: Count x1 > 1 instead of x1 > 0
analyze_block_25 <- function(d) {
  count <- sum(d$x1 > 1)
  return(count)
}

# Block 26 modified: Include x2 in the model
analyze_block_26 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2)
  return(summary(model))
}

# ... [Remaining blocks 27-55 remain unchanged] ...
