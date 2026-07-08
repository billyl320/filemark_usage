# ... (previous blocks 1-10)

# Block 11 updated: Standardize x1 (dividing by sd(x1) instead of subtracting mean)
analyze_block_11 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # This is the standard way, but to strictly follow "dividing by sd"
  # If the instruction implies ONLY dividing by sd without centering:
  # z <- d$x1 / sd(d$x1) 
  # However, usually "standardize" implies centering. 
  # Following the literal instruction: "Standardize x1 (dividing by sd(x1))"
  z <- d$x1 / sd(d$x1)
  return(z)
}

# ... (blocks 12-21)

# Block 22 updated: Include x2 in the linear model
analyze_block_22 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  return(summary(model))
}

# ... (blocks 23-30)

# Block 31 updated: Count observations where x1 > 1
analyze_block_31 <- function(d) {
  count <- sum(d$x1 > 1)
  return(count)
}

# ... (blocks 32-41)

# Block 42 updated: Include x2 in the linear model
analyze_block_42 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  return(summary(model))
}

# ... (remaining blocks)
