analyze_block_25 <- function(d) {
  # Standardize x1
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)

  # Compute the mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)

  # Linear model including both x1 and x2
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared

  return(list(sdz = sdz, mnz = mnz, mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3, rmse = rmse, r2 = r2))
}
