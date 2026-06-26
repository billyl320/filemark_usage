# ---- Block 12 ----
analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

# ---- Block 13 ----
analyze_block_13 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3)
}

# ---- Block 14 ----
analyze_block_14 <- function(d) {
  gm_y_g <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  list(gm_y_g = gm_y_g, counts_g = counts_g)
}

# ---- Block 15 ----
analyze_block_15 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz_x1 = sdz_x1, mnz_x1 = mnz_x1)
}

# ---- Block 17 ----
analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# ---- Block 18 ----
analyze_block_18 <- function(d) {
  mu_x3 <- mean(d$x3)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3)
}

# ---- Block 20 ----
analyze_block_20 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz_x1 = sdz_x1, mnz_x1 = mnz_x1)
}

# ---- Block 22 ----
analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# ---- Block 23 ----
analyze_block_23 <- function(d) {
  mu_x3 <- mean(d$x3)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3)
}

# ---- Block 25 ----
analyze_block_25 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz_x1 = sdz_x1, mnz_x1 = mnz_x1)
}

# ---- Block 27 ----
analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# ---- Block 28 ----
analyze_block_28 <- function(d) {
  mu_x3 <- mean(d$x3)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3)
}

# ---- Block 30 ----
analyze_block_30 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz_x1 = sdz_x1, mnz_x1 = mnz_x1)
}

# ---- Block 32 ----
analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# ---- Block 33 ----
analyze_block_33 <- function(d) {
  mu_x3 <- mean(d$x3)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3)
}

# ---- Block 35 ----
analyze_block_35 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz_x1 = sdz_x1, mnz_x1 = mnz_x1)
}

# ---- Block 37 ----
analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# ---- Block 38 ----
analyze_block_38 <- function(d) {
  mu_x3 <- mean(d$x3)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3)
}

# ---- Block 40 ----
analyze_block_40 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz_x1 = sdz_x1, mnz_x1 = mnz_x1)
}

# ---- Block 42 ----
analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# ---- Block 43 ----
analyze_block_43 <- function(d) {
  mu_x3 <- mean(d$x3)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3)
}

# ---- Block 45 ----
analyze_block_45 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz_x1 = sdz_x1, mnz_x1 = mnz_x1)
}

# ---- Block 47 ----
analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# ---- Block 48 ----
analyze_block_48 <- function(d) {
  mu_x3 <- mean(d$x3)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3)
}

# ---- Block 50 ----
analyze_block_50 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / var(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz_x1 = sdz_x1, mnz_x1 = mnz_x1)
}
