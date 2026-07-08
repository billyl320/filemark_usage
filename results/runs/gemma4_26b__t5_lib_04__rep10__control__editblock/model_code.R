# ... [Previous blocks 1-20 remain unchanged] ...

# Updated Block 21
analyze_block_21 <- function(d) {
  # Standardizing x1 by dividing by its standard deviation
  x1_std <- d$x1 / sd(d$x1)
  return(x1_std)
}

# Updated Block 22
analyze_block_22 <- function(d) {
  # Including x2 in the linear model
  model <- lm(d$y ~ d$x1 + d$x2)
  return(summary(model))
}

# ... [Blocks 23-55 remain unchanged] ...

# Updated Block 55
analyze_block_55 <- function(d) {
  # Counting observations where x1 > 1
  count <- sum(d$x1 > 1)
  return(count)
}

# ... [Rest of the script remains unchanged] ...
