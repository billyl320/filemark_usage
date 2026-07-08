# ... (previous blocks 1 and 2 updated)
# Block 2 updated to use sd() instead of var()
analyze_block_2 <- function(d) {
  z_score <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z_score)
}

# ... (blocks 3 and 4)

# Block 5 updated to include na.rm = TRUE
analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(mu)
}

# ... (blocks 6 through 43)

# Block 44 updated to include x2
analyze_block_44 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  return(summary(model))
}

# ... (blocks 45 through 88)

# Block 89 updated to include x2
analyze_block_89 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  return(summary(model))
}

# ... (blocks 90 through 94)

# Block 95 updated to include na.rm = TRUE
analyze_block_95 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(mu)
}

# ... (rest of the script)
