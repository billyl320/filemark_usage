analyze_block_12 <- function(d) {
  # linear model: y ~ x1 + x2
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

analyze_block_13 <- function(d) {
  # mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

analyze_block_15 <- function(d) {
  # standardize x1 by dividing by sd(x1)
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z_x1)
  mnz <- mean(z_x1)
  list(sdz = sdz, mnz = mnz)
}
