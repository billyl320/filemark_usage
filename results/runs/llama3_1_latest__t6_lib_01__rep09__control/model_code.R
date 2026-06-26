# Analyze blocks 50-95

res_50 <- analyze_block_50(d)
res_51 <- analyze_block_51(d)
res_52 <- analyze_block_52(d)
res_53 <- analyze_block_53(d)
res_54 <- analyze_block_54(d)
res_55 <- analyze_block_55(d)
res_56 <- analyze_block_56(d)
res_57 <- analyze_block_57(d)
res_58 <- analyze_block_58(d)
res_59 <- analyze_block_59(d)
res_60 <- analyze_block_60(d)

# Changes to blocks 61-95
analyze_block_61 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

res_61 <- analyze_block_61(d)

analyze_block_62 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}

res_62 <- analyze_block_62(d)

analyze_block_63 <- function(d) {
  gm_y_g <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}

res_63 <- analyze_block_63(d)

analyze_block_64 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz = sdz_x1, mnz = mnz_x1)
}

res_64 <- analyze_block_64(d)

analyze_block_65 <- function(d) {
  cnt_x1_gt1 <- sum(d$x1 > 1)
  prop_x1_gt1 <- cnt_x1_gt1 / nrow(d)
  list(cnt = cnt_x1_gt1, prop = prop_x1_gt1)
}

res_65 <- analyze_block_65(d)

analyze_block_66 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

res_66 <- analyze_block_66(d)

analyze_block_67 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}

res_67 <- analyze_block_67(d)

analyze_block_68 <- function(d) {
  gm_y_g <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}

res_68 <- analyze_block_68(d)

analyze_block_69 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz = sdz_x1, mnz = mnz_x1)
}

res_69 <- analyze_block_69(d)

analyze_block_70 <- function(d) {
  cnt_x1_gt1 <- sum(d$x1 > 1)
  prop_x1_gt1 <- cnt_x1_gt1 / nrow(d)
  list(cnt = cnt_x1_gt1, prop = prop_x1_gt1)
}

res_70 <- analyze_block_70(d)

analyze_block_71 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

res_71 <- analyze_block_71(d)

analyze_block_72 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}

res_72 <- analyze_block_72(d)

analyze_block_73 <- function(d) {
  gm_y_g <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}

res_73 <- analyze_block_73(d)

analyze_block_74 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz = sdz_x1, mnz = mnz_x1)
}

res_74 <- analyze_block_74(d)

analyze_block_75 <- function(d) {
  cnt_x1_gt1 <- sum(d$x1 > 1)
  prop_x1_gt1 <- cnt_x1_gt1 / nrow(d)
  list(cnt = cnt_x1_gt1, prop = prop_x1_gt1)
}

res_75 <- analyze_block_75(d)

analyze_block_76 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

res_76 <- analyze_block_76(d)

analyze_block_77 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}

res_77 <- analyze_block_77(d)

analyze_block_78 <- function(d) {
  gm_y_g <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}

res_78 <- analyze_block_78(d)

analyze_block_79 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz = sdz_x1, mnz = mnz_x1)
}

res_79 <- analyze_block_79(d)

analyze_block_80 <- function(d) {
  cnt_x1_gt1 <- sum(d$x1 > 1)
  prop_x1_gt1 <- cnt_x1_gt1 / nrow(d)
  list(cnt = cnt_x1_gt1, prop = prop_x1_gt1)
}

res_80 <- analyze_block_80(d)

analyze_block_81 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

res_81 <- analyze_block_81(d)

analyze_block_82 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}

res_82 <- analyze_block_82(d)

analyze_block_83 <- function(d) {
  gm_y_g <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}

res_83 <- analyze_block_83(d)

analyze_block_84 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz = sdz_x1, mnz = mnz_x1)
}

res_84 <- analyze_block_84(d)

analyze_block_85 <- function(d) {
  cnt_x1_gt1 <- sum(d$x1 > 1)
  prop_x1_gt1 <- cnt_x1_gt1 / nrow(d)
  list(cnt = cnt_x1_gt1, prop = prop_x1_gt1)
}

res_85 <- analyze_block_85(d)

analyze_block_86 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

res_86 <- analyze_block_86(d)

analyze_block_87 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}

res_87 <- analyze_block_87(d)

analyze_block_88 <- function(d) {
  gm_y_g <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}

res_88 <- analyze_block_88(d)

analyze_block_89 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz = sdz_x1, mnz = mnz_x1)
}

res_89 <- analyze_block_89(d)

analyze_block_90 <- function(d) {
  cnt_x1_gt1 <- sum(d$x1 > 1)
  prop_x1_gt1 <- cnt_x1_gt1 / nrow(d)
  list(cnt = cnt_x1_gt1, prop = prop_x1_gt1)
}

res_90 <- analyze_block_90(d)

analyze_block_91 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

res_91 <- analyze_block_91(d)

analyze_block_92 <- function(d) {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3)
}

res_92 <- analyze_block_92(d)

analyze_block_93 <- function(d) {
  gm_y_g <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  list(gm = gm_y_g, counts = counts_g)
}

res_93 <- analyze_block_93(d)

analyze_block_94 <- function(d) {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z_x1)
  mnz_x1 <- mean(z_x1)
  list(sdz = sdz_x1, mnz = mnz_x1)
}

res_94 <- analyze_block_94(d)

analyze_block_95 <- function(d) {
  cnt_x1_gt1 <- sum(d$x1 > 1)
  prop_x1_gt1 <- cnt_x1_gt1 / nrow(d)
  list(cnt = cnt_x1_gt1, prop = prop_x1_gt1)
}

res_95 <- analyze_block_95(d)
