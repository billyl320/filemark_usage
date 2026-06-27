# ... (previous code remains unchanged)

# Block 1: Updated to include x2 in the model
analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m))
}

# ... (intermediate code remains unchanged)

# Block 20: Updated threshold from 0 to 1
analyze_block_20 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... (intermediate code remains unchanged)

# Block 28: Updated from median to mean
analyze_block_28 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

# ... (intermediate code remains unchanged)

# Block 37: Updated to handle NAs in x3
analyze_block_37 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(mu)
}

# ... (rest of the script remains unchanged)
