# ... [previous code remains unchanged] ...

# Block 11 updated: Using sd() instead of var() for standardization
analyze_block_11 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}

# ... [intermediate code remains unchanged] ...

# Block 13 updated: Included x2 in the model
analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(m)
}

# ... [intermediate code remains unchanged] ...

# Block 22 updated: Corrected threshold from 0 to 1
analyze_block_22 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... [intermediate code remains unchanged] ...

# Block 33 updated: Included x2 in the model
analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(m)
}

# ... [rest of the code remains unchanged] ...
