# ... (previous code remains unchanged)

# Block 2 (Updated to use sd() instead of var() for standardization)
analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}

# ... (blocks 3 through 43 remain unchanged)

# Block 44 (Updated to include x2 in the model)
analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m))
}

# ... (blocks 45 through 88 remain unchanged)

# Block 89 (Updated to include x2 in the model)
analyze_block_89 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m))
}

# ... (blocks 90 through 94 remain unchanged)

# Block 95 (Updated to include na.rm = TRUE)
analyze_block_95 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(mu)
}

# ... (rest of the code remains unchanged)
