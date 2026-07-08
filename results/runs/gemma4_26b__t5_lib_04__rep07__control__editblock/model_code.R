# ... [previous blocks 1-10] ...

# Block 11: Updated to standardize x1 (dividing by sd)
analyze_block_11 <- function(d) {
  x1_std <- d$x1 / sd(d$x1)
  return(mean(x1_std))
}

# ... [blocks 12-21] ...

# Block 22: Updated to include x2 in the linear model
analyze_block_22 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  return(summary(model)$r.squared)
}

# ... [blocks 23-30] ...

# Block 31: Updated to count x1 > 1 (instead of x1 > 0)
analyze_block_31 <- function(d) {
  count <- sum(d$x1 > 1)
  return(count)
}

# ... [blocks 32-43] ...

# Block 44: Updated to include x2 in the linear model
analyze_block_44 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  return(summary(model)$r.squared)
}

# ... [remaining blocks] ...
