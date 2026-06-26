# Analyze block 20
analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(list(model = m))
}

# Analyze block 29 and 39
analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(list(count = cnt))
}

analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(list(count = cnt))
}

# Analyze block 47
analyze_block_47 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  return(list(group_means = gm))
}

# Analyze block 61
analyze_block_61 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  return(list(mean_x3 = mu))
}
