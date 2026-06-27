# ... [Previous code for make_data and other blocks remains unchanged] ...

# Updated blocks based on instructions:

# Block 22: Include x2 in the linear model
analyze_block_22 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2)
  return(summary(m)$r.squared)
}

# Block 48: Compute mean of x3 with na.rm = TRUE
analyze_block_48 <- function(d) {
  return(mean(d$x3, na.rm = TRUE))
}

# Block 50: Standardize x1 by dividing by sd(x1)
analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(mean(z))
}

# ... [Rest of the script remains unchanged] ...
