# ... [previous code remains unchanged] ...

# Block 22 updated: Include x2 in the linear model
analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  r.sq <- summary(m)$r.squared
  return(r.sq)
}

# ... [intermediate code remains unchanged] ...

# Block 48 updated: Compute mean of x3 with na.rm = TRUE
analyze_block_48 <- function(d) {
  m <- mean(d$x3, na.rm = TRUE)
  return(m)
}

# Block 50 updated: Standardize x1 by dividing by sd(x1)
analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}

# ... [rest of the code remains unchanged] ...
