# ... [Previous blocks 1-21 remain unchanged] ...

# Block 22: Updated to count x1 > 1
analyze_block_22 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... [Blocks 23-25 remain unchanged] ...

# Block 26: Updated standardization so that sd(z) == 1
analyze_block_26 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}

# ... [Blocks 27-32 remain unchanged] ...

# Block 33: Updated model to include x2
analyze_block_33 <- function(d) {
  mod <- lm(y ~ x1 + x2, data = d)
  return(summary(mod))
}

# ... [Remaining blocks remain unchanged] ...
