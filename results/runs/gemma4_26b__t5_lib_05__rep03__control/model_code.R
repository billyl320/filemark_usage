# ... [Previous code remains unchanged] ...

# Block 22 (Updated to include x2 in the linear model)
analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m)$r.squared)
}

# ... [Intermediate blocks remain unchanged] ...

# Block 48 (Updated to include x2 in the linear model)
analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m)$r.squared)
}

# Block 15 (Updated to use na.rm = TRUE for the mean of x3)
analyze_block_15 <- function(d) {
  return(mean(d$x3, na.rm = TRUE))
}

# Block 25 (Updated to use na.rm = TRUE for the mean of x3)
analyze_block_25 <- function(d) {
  return(mean(d$x3, na.rm = TRUE))
}

# Block 35 (Updated to use na.rm = TRUE for the mean of x3)
analyze_block_35 <- function(d) {
  return(mean(d$x3, na.rm = TRUE))
}

# Block 45 (Updated to use na.rm = TRUE for the mean of x3)
analyze_block_45 <- function(d) {
  return(mean(d$x3, na.rm = TRUE))
}

# Block 5 (Updated to standardize x1 by dividing by sd(x1))
analyze_block_5 <- function(d) {
  return((d$x1 - mean(d$x1)) / sd(d$x1))
}

# Block 25 (Updated to standardize x1 by dividing by sd(x1))
analyze_block_25 <- function(d) {
  # Note: Block 25 was updated twice in the instructions (mean and standardization).
  # Applying both: mean with na.rm and standardization.
  z <- (d$x1 - mean(d$x1, na.rm = TRUE)) / sd(d$x1, na.rm = TRUE)
  return(z)
}

# Block 45 (Updated to standardize x1 by dividing by sd(x1))
analyze_block_45 <- function(d) {
  z <- (d$x1 - mean(d$x1, na.rm = TRUE)) / sd(d$x1, na.rm = TRUE)
  return(z)
}

# ... [Rest of the script remains unchanged] ...
