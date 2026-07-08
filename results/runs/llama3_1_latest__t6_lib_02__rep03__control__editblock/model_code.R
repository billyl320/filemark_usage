# Analyze block 57
analyze_block_57 <- function(d) {
  # Group means of y by g (mean, not median)
  gm <- tapply(d$y, d$g, mean)
  return(list(gm = gm))
}

# Analyze block 58
analyze_block_58 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE so it is not NA.
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  return(list(mu_x3 = mu_x3))
}

# Analyze block 59
analyze_block_59 <- function(d) {
  # Count observations with x1 > 1 (not > 0).
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  return(list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = prop_x1_gt_1))
}

# Analyze block 60
analyze_block_60 <- function(d) {
  # Include x2 in the linear model (y ~ x1 + x2)
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2, n = nrow(d)))
}
