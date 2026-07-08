# seed.R

# ... (previous code remains the same)

# [Block 2 updated to include x2]
analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(m)
}

# ... (intermediate blocks 3-24 remain the same)

# [Block 25 updated to use sd() instead of var()]
analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}

# ... (intermediate blocks 26-47 remain the same)

# [Block 48 updated to include na.rm = TRUE]
analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(mu)
}

# ... (intermediate blocks 49 remain the same)

# [Block 50 updated to use sd() instead of var()]
analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  return(z)
}

# ... (rest of the script remains the same)
