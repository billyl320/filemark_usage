analyze_block_25 <- function(d) {
  # standardize x1 to unit standard deviation (sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  list(sdz = sdz, mnz = mnz)
}
analyze_block_48 <- function(d) {
  # average of x3 (with na.rm = TRUE to avoid NA values)
  mu <- mean(d$x3, na.rm = TRUE)
  
  # standard deviation and range of x3
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  
  list(mu = mu, sdv = sdv, rng = rng)
}
analyze_block_50 <- function(d) {
  # standardize x1 to unit standard deviation (sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  list(sdz = sdz, mnz = mnz)
}
analyze_block_52 <- function(d) {
  # two-predictor linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  
  # predictions and residuals
  preds <- predict(m)
  resid <- residuals(m)
  
  # in-sample RMSE and R-squared
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  
  list(rmse = rmse, r2 = r2)
}
analyze_block_54 <- function(d) {
  # two-predictor linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  
  # predictions and residuals
  preds <- predict(m)
  resid <- residuals(m)
  
  # in-sample RMSE and R-squared
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  
  list(rmse = rmse, r2 = r2)
}
analyze_block_55 <- function(d) {
  # standardize x1 to unit standard deviation (sdz == 1)
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  
  list(sdz = sdz, mnz = mnz)
}
