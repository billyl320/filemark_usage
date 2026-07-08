# ... [Previous code remains unchanged] ...

# Block 22: Updated to include x2 in the linear model
analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  r2 <- summary(m)$r.squared
  return(r2)
}

# ... [Intermediate blocks remain unchanged] ...

# Block 48: Updated to use na.rm = TRUE for the mean of x3
analyze_block_48 <- function(d) {
  m <- mean(d$x3, na.rm = TRUE)
  return(m)
}

# Block 50: Updated to use sd(x1) for standardization (so sdz == 1)
analyze_block_50 <- function(d) {
  m <- mean(d$x1)
  s <- sd(d$x1)
  z <- (d$x1 - m) / s
  sd_z <- sd(z)
  return(sd_z)
}

# ... [Remaining code remains unchanged] ...
