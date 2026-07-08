# ... [previous code remains unchanged] ...

# Block 22 updated: Include x2 in the linear model
analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m)$r.squared)
}

# ... [intermediate blocks remain unchanged] ...

# Block 48 updated: Compute mean of x3 with na.rm = TRUE
analyze_block_48 <- function(d) {
  return(mean(d$x3, na.rm = TRUE))
}

# ... [intermediate blocks remain unchanged] ...

# Block 50 updated: Standardize x1 by dividing by sd(x1)
analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(mean(z))
}

# ... [rest of the script remains unchanged] ...
