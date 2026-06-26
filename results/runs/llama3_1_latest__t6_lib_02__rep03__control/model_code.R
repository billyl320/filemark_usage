# Analyze block 57
analyze_block_57 <- function(d) {
  # Group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  return(list(gm = gm))
}

# Analyze block 58
analyze_block_58 <- function(d) {
  # Standardize x1 to unit variance
  z <- (d$x1 - mean(d$x1)) / sd(d$x1, na.rm = TRUE)
  return(list(z = z))
}

# Analyze block 59
analyze_block_59 <- function(d) {
  # Count observations with x1 > 1
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  return(list(cnt = cnt, prop = prop))
}

# Analyze block 60
analyze_block_60 <- function(d) {
  # Linear model: y ~ x1 + x2
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2, n = nrow(d)))
}

# Analyze block 61
analyze_block_61 <- function(d) {
  # Mean of x3 with na.rm = TRUE
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  return(list(mu = mu, sdv = sdv, rng = rng))
}
