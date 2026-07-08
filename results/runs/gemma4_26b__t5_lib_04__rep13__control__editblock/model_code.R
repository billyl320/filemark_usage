# ... (previous blocks 1-10)

# Block 11 updated: Standardize x1 (divide by sd)
analyze_block_11 <- function(d) {
  x1_scaled <- d$x1 / sd(d$x1)
  return(mean(x1_scaled))
}

# ... (blocks 12-21)

# Block 22 updated: Include x2 in the linear model
analyze_block_22 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  return(coef(model))
}

# ... (blocks 23-30)

# Block 31 updated: Count observations where x1 > 1
analyze_block_31 <- function(d) {
  return(sum(d$x1 > 1))
}

# ... (blocks 32-40)

# Block 41 updated: Include x2 in the linear model
analyze_block_41 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  return(coef(model))
}

# ... (remaining blocks)
