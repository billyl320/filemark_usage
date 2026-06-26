# ---- modified analyze_block_16 ----
analyze_block_16 <- function(d) {
  # Standardize x1 by dividing by sd(x1)
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  
  # Calculate summary statistics
  mu <- mean(d$y)
  sdv <- sd(d$y)
  rng <- range(d$y, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

# ---- modified analyze_block_17 ----
analyze_block_17 <- function(d) {
  # Count observations with x1 > 1 (not > 0)
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

# ---- modified analyze_block_18 ----
analyze_block_18 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
