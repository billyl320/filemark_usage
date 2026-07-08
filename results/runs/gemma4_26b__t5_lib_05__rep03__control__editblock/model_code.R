# ... [Previous code remains unchanged] ...

# Block 22: Updated to include x2 in the linear model
analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  r.sq <- summary(m)$r.squared
  return(r.sq)
}

# ... [Intermediate blocks remain unchanged] ...

# Block 48: Updated to use na.rm = TRUE for the mean calculation
analyze_block_48 <- function(d) {
  m <- mean(d$x3, na.rm = TRUE)
  return(m)
}

# ... [Intermediate blocks remain unchanged] ...

# Block 50: Updated to standardize x1 by dividing by sd(x1)
analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}

# ... [Rest of the script remains unchanged] ...
