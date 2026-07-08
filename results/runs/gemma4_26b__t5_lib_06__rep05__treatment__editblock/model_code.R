# ... (previous code remains unchanged)

# [Applied Change 1: Updated block 1 to include x2]
analyze_block_1 <- function(d) {
  res <- lm(y ~ x1 + x2, data = d)
  return(res)
}

# ... (intermediate blocks)

# [Applied Change 2: Updated block 20 to use threshold 1]
analyze_block_20 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(cnt)
}

# ... (intermediate blocks)

# [Applied Change 3: Updated block 28 to use mean instead of median]
analyze_block_28 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(gm)
}

# [Applied Change 4: Updated block 37 to handle NAs in x3]
analyze_block_37 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(mu)
}

# ... (rest of the code remains unchanged)
