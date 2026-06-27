# ... (previous code remains unchanged)

# Block 11 update: Corrected standardization to use sd() instead of var()
# Block 11
analyze_block_11 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}

# Block 13 update: Included x2 in the model specification
# Block 13
analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m))
}

# Block 22 update: Corrected threshold from 0 to 1
# Block 22
analyze_block_22 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# Block 33 update: Included x2 in the model specification
# Block 33
analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m))
}

# ... (rest of the code remains unchanged)
