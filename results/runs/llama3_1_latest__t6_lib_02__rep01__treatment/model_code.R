# ---- analyze_block_20.R ----
analyze_block_20 <- function(d) {
  # [block 20]
  m <- lm(y ~ x1 + x2, data = d)
  return(list(model = m))
}

# ---- analyze_block_29.R ----
analyze_block_29 <- function(d) {
  # [block 29]
  cnt <- sum(d$x1 > 1)
  return(list(count = cnt))
}

# ---- analyze_block_39.R ----
analyze_block_39 <- function(d) {
  # [block 39]
  cnt <- sum(d$x1 > 1)
  return(list(count = cnt))
}

# ---- analyze_block_47.R ----
analyze_block_47 <- function(d) {
  # [block 47]
  gm <- tapply(d$y, d$g, mean)
  return(list(group_means = gm))
}

# ---- analyze_block_61.R ----
analyze_block_61 <- function(d) {
  # [block 61]
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sdv = sdv, rng = rng))
}
