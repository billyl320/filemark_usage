# ... [Previous blocks 1-21 remain unchanged] ...

# Block 22 (Modified: Standardizing x1 by dividing by sd(x1) instead of full Z-score)
analyze_block_22 <- function(d) {
  x1_scaled <- d$x1 / sd(d$x1)
  return(mean(x1_scaled))
}

# Block 23 (Modified: Included x2 in the model)
analyze_block_23 <- function(d) {
  return(lm(y ~ x1 + x2, data = d)$coefficients[2])
}

# Block 24 (Modified: Count x1 > 1 instead of x1 > 0)
analyze_block_24 <- function(d) {
  return(sum(d$x1 > 1))
}

# Block 25 (Modified: Included x2 in the model)
analyze_block_25 <- function(d) {
  return(lm(y ~ x1 + x2, data = d)$coefficients[2])
}

# ... [Remaining blocks 26-55 remain unchanged] ...
