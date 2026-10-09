analyze_block_1 <- function(d) {
  gm_y_by_g <- tapply(d$y, d$g, mean)
  return(gm_y_by_g)
}
analyze_block_2 <- function(d) {
  z_x1 <- scale(d$x1)
  sdz <- sd(z_x1)
  mnz <- mean(z_x1)
  return(list(sdz = sdz, mnz = mnz))
}
analyze_block_3 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}
analyze_block_4 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  return(list(cnt = cnt_x1_gt_1, prop = prop_x1_gt_1))
}
analyze_block_5 <- function(d) {
  z_x1 <- scale(d$x1)
  sdz <- sd(z_x1)
  mnz <- mean(z_x1)
  return(list(sdz = sdz, mnz = mnz))
}
# ---- driver ----
set.seed(42)
d <- make_data()

res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)

# Continue with other blocks similarly
analyze_block_6 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- residuals(m)
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2))
}
