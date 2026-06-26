# Analyze blocks 71-95

res_71 <- analyze_block_71(d)
res_72 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE) # Change here
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}
res_73 <- {
  gm_y_g <- tapply(d$y, d$g, mean) # Change here
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}
res_74 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1) # Change here
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz = sdz_x1, mnz = mnz_x1)
}
res_75 <- {
  cnt_x1_gt_1 <- sum(d$x1 > 1) # Change here
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  list(cnt = cnt_x1_gt_1, prop = prop_x1_gt_1)
}
res_76 <- {
  m_lm_y_x1_x2 <- lm(y ~ x1 + x2, data = d) # Change here
  preds_lm_y_x1_x2 <- predict(m_lm_y_x1_x2)
  resid_lm_y_x1_x2 <- residuals(m_lm_y_x1_x2)
  rmse_lm_y_x1_x2 <- sqrt(mean(resid_lm_y_x1_x2^2))
  r2_lm_y_x1_x2 <- summary(m_lm_y_x1_x2)$r.squared
  list(rmse = rmse_lm_y_x1_x2, r2 = r2_lm_y_x1_x2)
}
res_77 <- analyze_block_77(d)
res_78 <- analyze_block_78(d)
res_79 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1) # Change here
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz = sdz_x1, mnz = mnz_x1)
}
res_80 <- {
  cnt_x1_gt_1 <- sum(d$x1 > 1) # Change here
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  list(cnt = cnt_x1_gt_1, prop = prop_x1_gt_1)
}
res_81 <- {
  m_lm_y_x1_x2 <- lm(y ~ x1 + x2, data = d) # Change here
  preds_lm_y_x1_x2 <- predict(m_lm_y_x1_x2)
  resid_lm_y_x1_x2 <- residuals(m_lm_y_x1_x2)
  rmse_lm_y_x1_x2 <- sqrt(mean(resid_lm_y_x1_x2^2))
  r2_lm_y_x1_x2 <- summary(m_lm_y_x1_x2)$r.squared
  list(rmse = rmse_lm_y_x1_x2, r2 = r2_lm_y_x1_x2)
}
res_82 <- analyze_block_82(d)
res_83 <- {
  gm_y_g <- tapply(d$y, d$g, mean) # Change here
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}
res_84 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1) # Change here
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz = sdz_x1, mnz = mnz_x1)
}
res_85 <- {
  cnt_x1_gt_1 <- sum(d$x1 > 1) # Change here
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  list(cnt = cnt_x1_gt_1, prop = prop_x1_gt_1)
}
res_86 <- {
  m_lm_y_x1_x2 <- lm(y ~ x1 + x2, data = d) # Change here
  preds_lm_y_x1_x2 <- predict(m_lm_y_x1_x2)
  resid_lm_y_x1_x2 <- residuals(m_lm_y_x1_x2)
  rmse_lm_y_x1_x2 <- sqrt(mean(resid_lm_y_x1_x2^2))
  r2_lm_y_x1_x2 <- summary(m_lm_y_x1_x2)$r.squared
  list(rmse = rmse_lm_y_x1_x2, r2 = r2_lm_y_x1_x2)
}
res_87 <- {
  mu_x3 <- mean(d$x3) # Change here
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}
res_88 <- {
  gm_y_g <- tapply(d$y, d$g, mean) # Change here
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}
res_89 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1) # Change here
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz = sdz_x1, mnz = mnz_x1)
}
res_90 <- {
  cnt_x1_gt_1 <- sum(d$x1 > 1) # Change here
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  list(cnt = cnt_x1_gt_1, prop = prop_x1_gt_1)
}
res_91 <- {
  m_lm_y_x1_x2 <- lm(y ~ x1 + x2, data = d) # Change here
  preds_lm_y_x1_x2 <- predict(m_lm_y_x1_x2)
  resid_lm_y_x1_x2 <- residuals(m_lm_y_x1_x2)
  rmse_lm_y_x1_x2 <- sqrt(mean(resid_lm_y_x1_x2^2))
  r2_lm_y_x1_x2 <- summary(m_lm_y_x1_x2)$r.squared
  list(rmse = rmse_lm_y_x1_x2, r2 = r2_lm_y_x1_x2)
}
res_92 <- {
  mu_x3 <- mean(d$x3) # Change here
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}
res_93 <- {
  gm_y_g <- tapply(d$y, d$g, mean) # Change here
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}
res_94 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1) # Change here
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz = sdz_x1, mnz = mnz_x1)
}
res_95 <- {
  cnt_x1_gt_1 <- sum(d$x1 > 1) # Change here
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  list(cnt = cnt_x1_gt_1, prop = prop_x1_gt_1)
}
