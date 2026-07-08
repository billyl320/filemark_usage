# ---- block 17 ----
analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# ---- block 18 ----
analyze_block_18 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x1 <- sd(d$x1)
  z_x1 <- (d$x1 - mean(d$x1)) / sdv_x1
  list(mu_x3 = mu_x3, sdz_x1 = sdv_x1, mnz_x1 = mean(z_x1))
}

# ---- block 19 ----
analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# ---- block 20 ----
analyze_block_20 <- function(d) {
  mu_x3 <- mean(d$x3)
  sdv_x1 <- sd(d$x1)
  z_x1 <- (d$x1 - mean(d$x1)) / sdv_x1
  list(mu_x3 = mu_x3, sdz_x1 = sdv_x1, mnz_x1 = mean(z_x1))
}
