# ... [Previous code remains unchanged] ...

# Block 22 (Updated to include x2)
analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m)$r.squared)
}

# ... [Intermediate blocks remain unchanged] ...

# Block 48 (Updated to include na.rm = TRUE)
analyze_block_48 <- function(d) {
  return(mean(d$x3, na.rm = TRUE))
}

# ... [Intermediate blocks remain unchanged] ...

# Block 50 (Updated to divide by sd(x1) instead of var(x1))
analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(mean(z))
}

# ... [Remaining code remains unchanged] ...
