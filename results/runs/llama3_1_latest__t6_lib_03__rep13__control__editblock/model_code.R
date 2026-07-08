# 57
analyze_block_57 <- function(d) {
  z <- d$x1 / sd(d$x1)
  list(sdz = sd(z), mnz = mean(z))
}

# 60
analyze_block_60 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3)
}

# 59
analyze_block_59 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# 64
analyze_block_64 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# 65
analyze_block_65 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sdv = sdv, rng = rng)
}
