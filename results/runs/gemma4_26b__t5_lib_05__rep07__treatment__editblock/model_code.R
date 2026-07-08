# ... (previous code remains unchanged)

# Updated block 2 to include x2 in the model
analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m)$coefficients)
}

# ... (intermediate blocks 3-24 remain unchanged)

# Updated block 25 to use sd() instead of var() for standardization
analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}

# ... (intermediate blocks 26-47 remain unchanged)

# Updated block 48 to handle NAs in the mean calculation
analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(mu)
}

# Updated block 50 to use sd() instead of var() for standardization
analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}

# ... (remaining code remains unchanged)
