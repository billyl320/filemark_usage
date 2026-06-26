# ---- analyze_block_57 ----
analyze_block_57 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  res <- list(sdz = 1, mnz = mean(z))
  return(res)
}

# ---- analyze_block_60 ----
analyze_block_60 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  res <- list(mu = mu, sdv = sdv, rng = rng)
  return(res)
}

# ---- analyze_block_59 ----
analyze_block_59 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  res <- list(rmse = rmse, r2 = r2, n = nrow(d))
  return(res)
}

# ---- analyze_block_61 ----
analyze_block_61 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  res <- list(gm = gm, counts = counts)
  return(res)
}
