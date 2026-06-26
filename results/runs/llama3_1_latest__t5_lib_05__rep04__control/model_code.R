# Analyze block 12
res_12 <- analyze_block_12(d)

# Analyze block 13
res_13 <- {
  m <- lm(y ~ x1 + x2, data = d) # Include x2 in the linear model
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# Analyze block 14
res_14 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE) # Compute the mean of x3 with na.rm = TRUE
  sdv_x1 <- sd(d$x1)
  z_x1 <- (d$x1 - mean(d$x1)) / sdv_x1 # Standardize x1 by dividing by sd(x1)
  list(mu_x3 = mu_x3, sdv_x1 = sdv_x1, z_x1 = z_x1)
}

# Analyze block 15
res_15 <- {
  m <- lm(y ~ x1 + x2, data = d) # Include x2 in the linear model
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

# Analyze block 16
res_16 <- {
  mu_x3 <- mean(d$x3) # Compute the mean of x3 with na.rm = TRUE
  sdv_x1 <- sd(d$x1)
  z_x1 <- (d$x1 - mean(d$x1)) / sdv_x1 # Standardize x1 by dividing by sd(x1)
  list(mu_x3 = mu_x3, sdv_x1 = sdv_x1, z_x1 = z_x1)
}
