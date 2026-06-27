# ... [Previous code remains unchanged] ...

# Block 72 updated: Standardize x1 (divide by sd)
analyze_block_72 <- function() {
  x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(x1_std)
}

# Block 73 updated: Include x2 in the linear model
analyze_block_73 <- function() {
  model <- lm(d$y ~ d$x1 + d$x2)
  return(summary(model))
}

# Block 74 updated: Include x2 in the linear model
analyze_block_74 <- function() {
  model <- lm(d$y ~ d$x1 + d$x2)
  return(summary(model))
}

# Block 75 updated: Include x2 in the linear model
analyze_block_75 <- function() {
  model <- lm(d$y ~ d$x1 + d$x2)
  return(summary(model))
}

# Block 76 updated: Compute mean of x3 with na.rm = TRUE
analyze_block_76 <- function() {
  return(mean(d$x3, na.rm = TRUE))
}

# ... [Remaining code remains unchanged] ...
