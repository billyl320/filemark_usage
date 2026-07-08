# ---- analyze_block_57 ----
analyze_block_57 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  res <- list(sdz = 1, mnz = mean(z))
  return(res)
}

# ---- analyze_block_60 ----
analyze_block_60 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  res <- list(mu_x3 = mu_x3)
  return(res)
}

# ---- analyze_block_59 ----
analyze_block_59 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  n <- nrow(d)
  res <- list(rmse = rmse, r2 = r2, n = n)
  return(res)
}

# ---- analyze_block_62 ----
analyze_block_62 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  res <- list(sdz = sdz, mnz = mnz)
  return(res)
}

# ---- analyze_block_65 ----
analyze_block_65 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  res <- list(mu_x3 = mu_x3, sdv = sdv, rng = rng)
  return(res)
}

# ---- analyze_block_67 ----
analyze_block_67 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  res <- list(sdz = sdz, mnz = mnz)
  return(res)
}
