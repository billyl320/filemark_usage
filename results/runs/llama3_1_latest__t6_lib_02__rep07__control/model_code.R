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
  res <- list(rmse = rmse, r2 = r2, n = nrow(d))
  return(res)
}(d)

# 61
res_61 <- {
  # mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  res <- list(mu_x3 = mu_x3)
  return(res)
}(d)

# 62
res_62 <- analyze_block_62(d)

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
  res <- list(cnt_x1_gt_1 = cnt_x1_gt_1)
  return(res)
}(d)

# 65
res_65 <- analyze_block_65(d)

# 66
res_66 <- {
  # mean of x3 with na.rm = TRUE
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  res <- list(mu_x3 = mu_x3)
  return(res)
}(d)

# 67
res_67 <- analyze_block_67(d)

# 68
res_68 <- {
  # standardize x1 to unit variance (mean = 0, sd = 1)
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  res <- list(z_x1 = z_x1)
  return(res)
}(d)

# 69
res_69 <- {
  # count observations with x1 > 1
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  res <- list(cnt_x1_gt_1 = cnt_x1_gt_1)
  return(res)
}(d)

# 70
res_70 <- analyze_block_70(d)

# ... (rest of the code remains the same)
