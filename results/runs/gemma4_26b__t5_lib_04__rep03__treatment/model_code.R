# ... [Previous code remains unchanged] ...

# Block 11 (Updated to use sd() instead of var())
analyze_block_11 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}

# Block 13 (Updated to include x2)
analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m))
}

# Block 22 (Updated threshold to 1)
analyze_block_22 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# Block 33 (Updated to include x2)
analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m))
}

# ... [Remaining code remains unchanged] ...
