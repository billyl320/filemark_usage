# ---- driver ----
set.seed(42)
d <- make_data()
res_57 <- analyze_block_57(d)
res_58 <- analyze_block_58(d)
res_59 <- analyze_block_59(d)
res_60 <- analyze_block_60(d)
res_61 <- analyze_block_61(d)
res_62 <- analyze_block_62(d)
res_63 <- analyze_block_63(d)
res_64 <- analyze_block_64(d)
res_65 <- analyze_block_65(d)
res_66 <- analyze_block_66(d)
res_67 <- analyze_block_67(d)
res_68 <- analyze_block_68(d)
res_69 <- analyze_block_69(d)
res_70 <- analyze_block_70(d)
res_71 <- analyze_block_71(d)
res_72 <- analyze_block_72(d)
res_73 <- analyze_block_73(d)
res_74 <- analyze_block_74(d)
res_75 <- analyze_block_75(d)
res_76 <- analyze_block_76(d)
res_77 <- analyze_block_77(d)
res_78 <- analyze_block_78(d)
res_79 <- analyze_block_79(d)
res_80 <- analyze_block_80(d)
res_81 <- analyze_block_81(d)
res_82 <- analyze_block_82(d)
res_83 <- analyze_block_83(d)
res_84 <- analyze_block_84(d)
res_85 <- analyze_block_85(d)
res_86 <- analyze_block_86(d)
res_87 <- analyze_block_87(d)
res_88 <- analyze_block_88(d)
res_89 <- analyze_block_89(d)
res_90 <- analyze_block_90(d)
res_91 <- analyze_block_91(d)
res_92 <- analyze_block_92(d)
res_93 <- analyze_block_93(d)
res_94 <- analyze_block_94(d)
res_95 <- analyze_block_95(d)

# Modified functions
analyze_block_57 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$r.squared
  return(res)
}

analyze_block_58 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(z = z, mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

analyze_block_59 <- function(d) {
  gm_y <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  return(list(gm_y = gm_y, counts_g = counts_g))
}

analyze_block_60 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z)
  mnz_x1 <- mean(z)
  return(list(sdz_x1 = sdz_x1, mnz_x1 = mnz_x1))
}

analyze_block_61 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  return(list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = prop_x1_gt_1))
}

analyze_block_62 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$r.squared
  return(res)
}

analyze_block_63 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(z = z, mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

analyze_block_64 <- function(d) {
  gm_y <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  return(list(gm_y = gm_y, counts_g = counts_g))
}

analyze_block_65 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z)
  mnz_x1 <- mean(z)
  return(list(sdz_x1 = sdz_x1, mnz_x1 = mnz_x1))
}

analyze_block_66 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  return(list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = prop_x1_gt_1))
}

analyze_block_67 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$r.squared
  return(res)
}

analyze_block_68 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(z = z, mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

analyze_block_69 <- function(d) {
  gm_y <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  return(list(gm_y = gm_y, counts_g = counts_g))
}

analyze_block_70 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z)
  mnz_x1 <- mean(z)
  return(list(sdz_x1 = sdz_x1, mnz_x1 = mnz_x1))
}

analyze_block_71 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  return(list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = prop_x1_gt_1))
}

analyze_block_72 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$r.squared
  return(res)
}

analyze_block_73 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(z = z, mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

analyze_block_74 <- function(d) {
  gm_y <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  return(list(gm_y = gm_y, counts_g = counts_g))
}

analyze_block_75 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z)
  mnz_x1 <- mean(z)
  return(list(sdz_x1 = sdz_x1, mnz_x1 = mnz_x1))
}

analyze_block_76 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  return(list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = prop_x1_gt_1))
}

analyze_block_77 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$r.squared
  return(res)
}

analyze_block_78 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(z = z, mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

analyze_block_79 <- function(d) {
  gm_y <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  return(list(gm_y = gm_y, counts_g = counts_g))
}

analyze_block_80 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z)
  mnz_x1 <- mean(z)
  return(list(sdz_x1 = sdz_x1, mnz_x1 = mnz_x1))
}

analyze_block_81 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  return(list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = prop_x1_gt_1))
}

analyze_block_82 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$r.squared
  return(res)
}

analyze_block_83 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(z = z, mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

analyze_block_84 <- function(d) {
  gm_y <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  return(list(gm_y = gm_y, counts_g = counts_g))
}

analyze_block_85 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z)
  mnz_x1 <- mean(z)
  return(list(sdz_x1 = sdz_x1, mnz_x1 = mnz_x1))
}

analyze_block_86 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  return(list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = prop_x1_gt_1))
}

analyze_block_87 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$r.squared
  return(res)
}

analyze_block_88 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(z = z, mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

analyze_block_89 <- function(d) {
  gm_y <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  return(list(gm_y = gm_y, counts_g = counts_g))
}

analyze_block_90 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z)
  mnz_x1 <- mean(z)
  return(list(sdz_x1 = sdz_x1, mnz_x1 = mnz_x1))
}

analyze_block_91 <- function(d) {
  cnt_x1_gt_1 <- sum(d$x1 > 1)
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  return(list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_x1_gt_1 = prop_x1_gt_1))
}

analyze_block_92 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  res <- summary(m)$r.squared
  return(res)
}

analyze_block_93 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  return(list(z = z, mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3))
}

analyze_block_94 <- function(d) {
  gm_y <- tapply(d$y, d$g, mean)
  counts_g <- table(d$g)
  return(list(gm_y = gm_y, counts_g = counts_g))
}

analyze_block_95 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz_x1 <- sd(z)
  mnz_x1 <- mean(z)
  return(list(sdz_x1 = sdz_x1, mnz_x1 = mnz_x1))
}
