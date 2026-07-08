# ... [Previous blocks 1-21 remain unchanged] ...

# Block 22 updated: Standardize x1 (divide by sd)
analyze_block_22 <- function(d) {
  x1_std <- d$x1 / sd(d$x1)
  return(x1_std)
}

# Block 23 updated: Include x2 in the linear model
analyze_block_22 <- function(d) {
  x1_std <- d$x1 / sd(d$x1)
  return(x1_std)
}

# Block 23 updated: Include x2 in the linear model
analyze_block_23 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  return(model)
}

# ... [Blocks 24-41 remain unchanged] ...

# Block 42 updated: Count x1 > 1 (instead of x1 > 0)
analyze_block_42 <- function(d) {
  count <- sum(d$x1 > 1)
  return(count)
}

# ... [Blocks 43-52 remain unchanged] ...

# Block 53 updated: Include x2 in the linear model
analyze_block_53 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  return(model)
}

# ... [Remaining blocks remain unchanged] ...
