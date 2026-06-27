# ... [Previous blocks 1-21 remain unchanged] ...

# Block 22 updated: Standardize x1 (division by sd)
analyze_block_22 <- function(d) {
  x1_scaled <- d$x1 / sd(d$x1)
  return(mean(x1_scaled))
}

# Block 23 updated: Include x2 in the model
analyze_block_23 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2)
  return(summary(model)$r.squared)
}

# Block 24 updated: Include x2 in the model
analyze_block_24 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2)
  return(summary(model)$r.squared)
}

# Block 25 updated: Count x1 > 1 instead of x1 > 0
analyze_block_25 <- function(d) {
  return(sum(d$x1 > 1))
}

# Block 26 updated: Include x2 in the model
analyze_block_26 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2)
  return(summary(model)$r.squared)
}

# ... [Remaining blocks 27-55 remain unchanged] ...
