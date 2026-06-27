# ... [Previous blocks 1-12 remain unchanged] ...

# Block 13 (Updated from median to mean)
analyze_block_13 <- function(d) {
  res <- aggregate(y ~ g, data = d, FUN = mean)
  return(res)
}

# ... [Blocks 14-22 remain unchanged] ...

# Block 23 (Updated from median to mean)
analyze_block_23 <- function(d) {
  res <- aggregate(y ~ g, data = d, FUN = mean)
  return(res)
}

# ... [Blocks 24-34 remain unchanged] ...

# Block 35 (Updated from x1 > 0 to x1 > 1)
analyze_block_35 <- function(d) {
  res <- d[d$x1 > 1, ]
  return(res)
}

# ... [Blocks 36-55 remain unchanged] ...

# Note: The driver code remains the same, calling the updated functions.
