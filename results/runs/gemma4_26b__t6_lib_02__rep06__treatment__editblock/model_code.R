# ... (previous code)

# Block 20 (Updated to include x2)
analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(m)
}

# ... (intermediate code)

# Block 29 (Updated threshold from 0 to 1)
analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... (intermediate code)

# Block 39 (Updated threshold from 0 to 1)
analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... (intermediate code)

# Block 47 (Updated median to mean)
analyze_block_47 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

# ... (intermediate code)

# Block 61 (Updated to handle NAs in x3)
analyze_block_61 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(mu)
}

# ... (rest of the code)
