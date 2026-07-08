# ... [Previous blocks 1-10 remain unchanged] ...

# Block 11 updated: Standardize x1 by dividing by sd(x1)
analyze_block_11 <- function(d) {
  x1_std <- d$x1 / sd(d$x1)
  return(mean(x1_std))
}

# ... [Blocks 12-21 remain unchanged] ...

# Block 22 updated: Count observations where x1 > 1
analyze_block_22 <- function(d) {
  return(sum(d$x1 > 1))
}

# ... [Blocks 23-31 remain unchanged] ...

# Block 32 updated: Include x2 in the linear model
analyze_block_32 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2)
  return(summary(model)$r.squared)
}

# ... [Blocks 33-41 remain unchanged] ...

# Block 42 updated: Include x2 in the linear model
analyze_block_42 <- function(d) {
  model <- lm(d$y ~ d$x1 + d$x2)
  return(summary(model)$r.squared)
}

# ... [Remaining blocks 43-55 remain unchanged] ...
