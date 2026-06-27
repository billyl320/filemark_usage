# ... [Previous code remains unchanged] ...

# Block 72: Updated to divide by sd(x1) to ensure sdz == 1
analyze_block_72 <- function(d) {
  x1 <- d$x1
  sd_x1 <- sd(x1)
  res <- (x1 - mean(x1)) / sd_x1
  return(res)
}

# Block 84: Updated to include x2 in the linear model
analyze_block_84 <- function(d) {
  res <- lm(d$y ~ d$x1 + d$x2)
  return(res)
}

# Block 85: Updated to include x2 in the linear model
analyze_block_85 <- function(d) {
  res <- lm(d$y ~ d$x1 + d$x2)
  return(res)

# Block 95: Updated to include na.rm = TRUE in the mean calculation
analyze_block_95 <- function(d) {
  res <- mean(d$x3, na.rm = TRUE)
  return(res)
}

# ... [Remaining code remains unchanged] ...
