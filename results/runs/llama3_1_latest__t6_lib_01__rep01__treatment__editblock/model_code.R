# Analyze block 35: count x1 > 1 (not x1 > 0)
analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1) # [block 35]
  return(cnt)
}

# Analyze block 48: group MEANS, not medians
analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$g, mean)       # [block 48]
  return(gm)
}

# Analyze block 71: include predictor x2 in the model
analyze_block_71 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 71]
  return(m)
}

# Analyze block 79: standardizing divides by the standard deviation
analyze_block_79 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)     # [block 79]
  return(z)
}

# Analyze block 87: handle NA in x3 when calculating mean
analyze_block_87 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 87]
  return(mu)
}
