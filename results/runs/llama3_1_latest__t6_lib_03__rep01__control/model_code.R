# Modified analyze_block_57 function
analyze_block_57 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  list(sdz = 1, mnz = mean(z))
}

# Modified analyze_block_60 function
analyze_block_60 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}

# Modified analyze_block_59 function
analyze_block_59 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# Modified analyze_block_64 function
analyze_block_64 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
