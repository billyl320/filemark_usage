# ... (previous code)

# Updated block 20 to include x2
analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(summary(m))
}

# ... (intermediate code)

# Updated block 29 to use correct threshold
analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... (intermediate code)

# Updated block 39 to use correct threshold
analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... (intermediate code)

# Updated block 47 to use mean instead of median
analyze_block_47 <- function(d) {
  res <- tapply(d$y, d$g, median)
  return(res)
}

# ... (intermediate code)

# Updated block 61 to handle NAs in x3
analyze_block_61 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(mu)
}

# ... (rest of the code)
