# ... (previous blocks 1 and 2 updated)
# Block 2 updated: changed var() to sd()
analyze_block_2 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}

# ... (previous blocks 3 and 4 updated)
# Block 5 updated: added na.rm = TRUE
analyze_block_5 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(mu)
}

# ... (previous blocks 6 through 43)

# Block 44 updated: included x2 in the model
analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(m)
}

# ... (previous blocks 45 through 88)

# Block 89 updated: included x2 in the model
analyze_block_89 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(m)
}

# ... (previous blocks 90 through 94)

# Block 95 updated: added na.rm = TRUE
analyze_block_95 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(mu)
}

# ... (rest of the script)
