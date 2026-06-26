analyze_block_57 <- function(d) {
  # 2. Include x2 in the linear model (y ~ x1 + x2) for this block.
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$r.squared
  return(list(r_squared = res))
}

analyze_block_60 <- function(d) {
  # 3. Standardize x1 by dividing by sd(x1) (so sdz == 1).
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  return(list(sdz = sdz, mnz = mnz))
}

analyze_block_63 <- function(d) {
  # 4. Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mu <- mean(d$x3, na.rm = TRUE)
  return(list(mu = mu))
}

analyze_block_61 <- function(d) {
  # 5. Count observations with x1 > 1 (not > 0).
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  return(list(cnt = cnt, prop = prop))
}
