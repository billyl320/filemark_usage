# Updated blocks based on feedback

# Block 2 updated to include x2 in the model
analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m)$coefficients)
}

# Block 25 updated to use sd() instead of var() for standardization
analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}

# Block 48 updated to include na.rm = TRUE for the mean calculation
analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(mu)
}

# Block 50 updated to use sd() instead of var() for standardization
analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}
