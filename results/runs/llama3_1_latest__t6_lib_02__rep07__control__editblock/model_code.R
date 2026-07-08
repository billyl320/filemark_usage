# ---- driver ----
set.seed(42)
d <- make_data()

# 57
res_57 <- analyze_block_57(d)

# 58
res_58 <- {
  # standardize x1 to unit variance (mean = 0, sd = 1)
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  res <- list(z_x1 = z_x1)
  return(res)
}(d)

# 59
res_59 <- {
  # count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  res <- list(cnt_x1_gt_1 = cnt_x1_gt_1)
  return(res)
}(d)

# 60
res_60 <- {
  # linear model: y ~ x1 + x2
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  res <- list(rmse = rmse, r2 = r2)
  return(res)
}(d)

# 61
res_61 <- {
  # compute mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  res <- list(mu_x3 = mu_x3)
  return(res)
}(d)

# 62
res_62 <- {
  # group means of y by g (mean, not median)
  gm_y_g <- tapply(d$y, d$g, mean)
  counts <- table(d$g)
  res <- list(gm_y_g = gm_y_g, counts = counts)
  return(res)
}(d)

# 63
res_63 <- {
  # standardize x1 to unit variance (mean = 0, sd = 1)
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  res <- list(z_x1 = z_x1)
  return(res)
}(d)

# 64
res_64 <- {
  # count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  res <- list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = prop_x1_gt_1)
  return(res)
}(d)

# 65
res_65 <- {
  # linear model: y ~ x1 + x2
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  res <- list(rmse = rmse, r2 = r2)
  return(res)
}(d)

# 66
res_66 <- {
  # compute mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  res <- list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3)
  return(res)
}(d)

# ... (rest of the code remains the same)
