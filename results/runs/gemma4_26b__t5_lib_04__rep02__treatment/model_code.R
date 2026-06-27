# ... [Previous code remains unchanged] ...

# Block 11 (Updated to use standard deviation instead of variance)
analyze_block_11 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  # ... [rest of block 11]
}

# Block 13 (Updated to include x2)
analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  # ... [rest of block 13]
}

# Block 22 (Updated threshold from 0 to 1)
analyze_block_22 <- function(d) {
  cnt <- sum(d$x1 > 1)
  # ... [rest of block 22]
}

# Block 33 (Updated to include x2)
analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  # ... [rest of block 33]
}

# ... [Rest of the file remains unchanged] ...
