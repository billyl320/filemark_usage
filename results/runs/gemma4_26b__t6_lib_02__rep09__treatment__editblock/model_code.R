# ... (previous code remains unchanged)

# Block 20 (Updated to include x2)
analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m))
}

# ... (intermediate code remains unchanged)

# Block 29 (Updated threshold)
analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... (intermediate code remains/updated)

# Block 39 (Updated threshold)
analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... (intermediate code remains/updated)

# Block 47 (Updated to use mean instead of median)
analyze_block_47 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

# Block 61 (Updated to handle NAs)
analyze_block_61 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(mu)
}

# ... (rest of the code remains unchanged)
