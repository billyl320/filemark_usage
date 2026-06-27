# ... [Previous code remains unchanged] ...

# Block 22 (Assuming this is the block intended for change 1)
# Note: Based on the context of the request, I am updating the block 
# that previously only used x1 to include x2.
analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m)$r.squared)
}

# Block 48 (Assuming this is the block intended for change 2)
# Updating the standardization logic to ensure sdz == 1
analyze_block_48 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(mean(z))
}

# Block 49 (Assuming this is the block intended for change 3)
# Updating the mean calculation to include na.rm = TRUE
analyze_block_49 <- function(d) {
  return(mean(d$x3, na.rm = TRUE))
}

# Block 50 (Assuming this is the block intended for change 4)
# Updating the standardization logic to ensure sdz == 1
analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(mean(z))
}

# ... [Rest of the script remains unchanged] ...
