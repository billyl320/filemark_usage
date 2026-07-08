# ---- analyze_block_20.R ----
analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  return(list(model = m))
}

# ---- analyze_block_29.R ----
analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(list(count = cnt))
}

# ---- analyze_block_39.R ----
analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)
  return(list(count = cnt))
}

# ---- analyze_block_47.R ----
analyze_block_47 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  return(list(group_means = gm, group_counts = counts))
}

# ---- analyze_block_61.R ----
analyze_block_61 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  return(list(mean_x3 = mu, sd_x3 = sdv, minmax_x3 = rng))
}
