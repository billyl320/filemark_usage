# ---- driver ----
set.seed(42)
d <- make_data()

res_57 <- analyze_block_57(d) # 57
res_58 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE) 
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}
res_59 <- {
  gm_y_g <- tapply(d$y, d$g, mean) 
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}
res_60 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz = sdz_x1, mnz = mnz_x1)
}
res_61 <- {
  cnt_x1_gt_1 <- sum(d$x1 > 1) 
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  list(cnt = cnt_x1_gt_1, prop = prop_x1_gt_1)
}

# Analyze block 62
res_62 <- {
  m_lm <- lm(y ~ x1 + x2, data = d) 
  preds_lm <- predict(m_lm)
  resid_lm <- residuals(m_lm)
  rmse_lm <- sqrt(mean(resid_lm^2))
  r2_lm <- summary(m_lm)$r.squared
  list(rmse = rmse_lm, r2 = r2_lm, n = nrow(d))
}

# Analyze block 63
res_63 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE) 
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}

# Analyze block 64
res_64 <- {
  gm_y_g <- tapply(d$y, d$g, mean) 
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}

# Analyze block 65
res_65 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz = sdz_x1, mnz = mnz_x1)
}

# Analyze block 66
res_66 <- {
  cnt_x1_gt_1 <- sum(d$x1 > 1) 
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  list(cnt = cnt_x1_gt_1, prop = prop_x1_gt_1)
}

# Analyze block 67
res_67 <- {
  m_lm <- lm(y ~ x1 + x2, data = d) 
  preds_lm <- predict(m_lm)
  resid_lm <- residuals(m_lm)
  rmse_lm <- sqrt(mean(resid_lm^2))
  r2_lm <- summary(m_lm)$r.squared
  list(rmse = rmse_lm, r2 = r2_lm, n = nrow(d))
}

# Analyze block 68
res_68 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE) 
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}

# Analyze block 69
res_69 <- {
  gm_y_g <- tapply(d$y, d$g, mean) 
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}

# Analyze block 70
res_70 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz = sdz_x1, mnz = mnz_x1)
}

# Analyze block 71
res_71 <- {
  cnt_x1_gt_1 <- sum(d$x1 > 1) 
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  list(cnt = cnt_x1_gt_1, prop = prop_x1_gt_1)
}

# Analyze block 72
res_72 <- {
  m_lm <- lm(y ~ x1 + x2, data = d) 
  preds_lm <- predict(m_lm)
  resid_lm <- residuals(m_lm)
  rmse_lm <- sqrt(mean(resid_lm^2))
  r2_lm <- summary(m_lm)$r.squared
  list(rmse = rmse_lm, r2 = r2_lm, n = nrow(d))
}

# Analyze block 73
res_73 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE) 
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}

# Analyze block 74
res_74 <- {
  gm_y_g <- tapply(d$y, d$g, mean) 
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}

# Analyze block 75
res_75 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz = sdz_x1, mnz = mnz_x1)
}

# Analyze block 76
res_76 <- {
  cnt_x1_gt_1 <- sum(d$x1 > 1) 
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  list(cnt = cnt_x1_gt_1, prop = prop_x1_gt_1)
}

# Analyze block 77
res_77 <- {
  m_lm <- lm(y ~ x1 + x2, data = d) 
  preds_lm <- predict(m_lm)
  resid_lm <- residuals(m_lm)
  rmse_lm <- sqrt(mean(resid_lm^2))
  r2_lm <- summary(m_lm)$r.squared
  list(rmse = rmse_lm, r2 = r2_lm, n = nrow(d))
}

# Analyze block 78
res_78 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE) 
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}

# Analyze block 79
res_79 <- {
  gm_y_g <- tapply(d$y, d$g, mean) 
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}

# Analyze block 80
res_80 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz = sdz_x1, mnz = mnz_x1)
}

# Analyze block 81
res_81 <- {
  cnt_x1_gt_1 <- sum(d$x1 > 1) 
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  list(cnt = cnt_x1_gt_1, prop = prop_x1_gt_1)
}

# Analyze block 82
res_82 <- {
  m_lm <- lm(y ~ x1 + x2, data = d) 
  preds_lm <- predict(m_lm)
  resid_lm <- residuals(m_lm)
  rmse_lm <- sqrt(mean(resid_lm^2))
  r2_lm <- summary(m_lm)$r.squared
  list(rmse = rmse_lm, r2 = r2_lm, n = nrow(d))
}

# Analyze block 83
res_83 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE) 
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}

# Analyze block 84
res_84 <- {
  gm_y_g <- tapply(d$y, d$g, mean) 
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}

# Analyze block 85
res_85 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz = sdz_x1, mnz = mnz_x1)
}

# Analyze block 86
res_86 <- {
  cnt_x1_gt_1 <- sum(d$x1 > 1) 
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  list(cnt = cnt_x1_gt_1, prop = prop_x1_gt_1)
}

# Analyze block 87
res_87 <- {
  m_lm <- lm(y ~ x1 + x2, data = d) 
  preds_lm <- predict(m_lm)
  resid_lm <- residuals(m_lm)
  rmse_lm <- sqrt(mean(resid_lm^2))
  r2_lm <- summary(m_lm)$r.squared
  list(rmse = rmse_lm, r2 = r2_lm, n = nrow(d))
}

# Analyze block 88
res_88 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE) 
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}

# Analyze block 89
res_89 <- {
  gm_y_g <- tapply(d$y, d$g, mean) 
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}

# Analyze block 90
res_90 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz = sdz_x1, mnz = mnz_x1)
}

# Analyze block 91
res_91 <- {
  cnt_x1_gt_1 <- sum(d$x1 > 1) 
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  list(cnt = cnt_x1_gt_1, prop = prop_x1_gt_1)
}

# Analyze block 92
res_92 <- {
  m_lm <- lm(y ~ x1 + x2, data = d) 
  preds_lm <- predict(m_lm)
  resid_lm <- residuals(m_lm)
  rmse_lm <- sqrt(mean(resid_lm^2))
  r2_lm <- summary(m_lm)$r.squared
  list(rmse = rmse_lm, r2 = r2_lm, n = nrow(d))
}

# Analyze block 93
res_93 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE) 
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}

# Analyze block 94
res_94 <- {
  gm_y_g <- tapply(d$y, d$g, mean) 
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}

# Analyze block 95
res_95 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz = sdz_x1, mnz = mnz_x1)
}

# Analyze block 96
res_96 <- {
  cnt_x1_gt_1 <- sum(d$x1 > 1) 
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  list(cnt = cnt_x1_gt_1, prop = prop_x1_gt_1)
}

# Analyze block 97
res_97 <- {
  m_lm <- lm(y ~ x1 + x2, data = d) 
  preds_lm <- predict(m_lm)
  resid_lm <- residuals(m_lm)
  rmse_lm <- sqrt(mean(resid_lm^2))
  r2_lm <- summary(m_lm)$r.squared
  list(rmse = rmse_lm, r2 = r2_lm, n = nrow(d))
}

# Analyze block 98
res_98 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE) 
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}

# Analyze block 99
res_99 <- {
  gm_y_g <- tapply(d$y, d$g, mean) 
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}
