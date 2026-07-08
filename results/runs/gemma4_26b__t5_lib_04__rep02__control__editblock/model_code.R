# ... [Previous blocks 1-10 remain unchanged] ...

# Block 11 modified: Standardize x1 (divide by sd)
analyze_block_11 <- function(d) {
  x1_std <- d$x1 / sd(d$x1)
  return(mean(x1_std))
}

# Block 12 modified: Standardize x1 (divide by sd)
analyze_block_12 <- function(d) {
  x1_std <- d$x1 / sd(d$x1)
  return(mean(x1_std))
}

# ... [Blocks 13-21 remain unchanged] ...

# Block 22 modified: Include x2 in the linear model
analyze_block_22 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  return(summary(model)$r.squared)
}

# ... [Blocks 23-30 remain unchanged] ...

# Block 31 modified: Count x1 > 1 (instead of x1 > 0)
analyze_block_31 <- function(d) {
  return(sum(d$x1 > 1))
}

# ... [Blocks 32-55 remain unchanged] ...
