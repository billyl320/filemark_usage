# ... (previous code remains the same)

# Block 11: Corrected standardization to use sd() instead of var()
analyze_block_11 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}

# ... (intermediate code)

# Block 13: Updated to include x2 as a predictor
analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m))
}

# ... (intermediate code)

# Block 22: Updated threshold from 0 to 1
analyze_block_22 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... (intermediate code)

# Block 33: Updated to include x2 as a predictor
analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m))
}

# ... (rest of the code remains the same)
