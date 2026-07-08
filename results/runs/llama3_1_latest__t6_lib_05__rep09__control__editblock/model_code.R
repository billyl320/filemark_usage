# ---- block 57 ----
res_57 <- analyze_block_57(d)

# ---- block 58 ----
analyze_block_58 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x1 <- sd(d$x1)
  z_x1 <- d$x1 / sdv_x1
  list(mu_x3 = mu_x3, sd_z_x1 = sdv_x1, mn_z_x1 = mean(z_x1))
}
res_58 <- analyze_block_58(d)

# ---- block 59 ----
analyze_block_59 <- function(d) {
  gm_y_g <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  list(gm_y_g = gm_y_g, counts_g = counts_g)
}
res_59 <- analyze_block_59(d)

# ---- block 60 ----
analyze_block_60 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz_x1 = sdz_x1, mnz_x1 = mnz_x1)
}
res_60 <- analyze_block_60(d)

# ---- block 61 ----
analyze_block_61 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = prop_x1_gt_1)
}
res_61 <- analyze_block_61(d)

# ---- block 62 ----
analyze_block_62 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, nrow_d = nrow(d))
}
res_62 <- analyze_block_62(d)

# ... (rest of the blocks remain unchanged)
