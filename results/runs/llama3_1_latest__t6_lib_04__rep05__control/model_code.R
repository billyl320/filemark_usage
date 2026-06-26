# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)
res_10 <- analyze_block_10(d)
res_11 <- analyze_block_11(d)
res_12 <- analyze_block_12(d)
res_13 <- analyze_block_13(d)
res_14 <- analyze_block_14(d)
res_15 <- analyze_block_15(d)
res_16 <- analyze_block_16(d)
res_17 <- analyze_block_17(d)
res_18 <- analyze_block_18(d)
res_19 <- analyze_block_19(d)
res_20 <- analyze_block_20(d)
res_21 <- analyze_block_21(d)
res_22 <- analyze_block_22(d)
res_23 <- analyze_block_23(d)
res_24 <- analyze_block_24(d)
res_25 <- analyze_block_25(d)
res_26 <- analyze_block_26(d)
res_27 <- analyze_block_27(d)
res_28 <- analyze_block_28(d)
res_29 <- analyze_block_29(d)
res_30 <- analyze_block_30(d)
res_31 <- analyze_block_31(d)
res_32 <- analyze_block_32(d)
res_33 <- analyze_block_33(d)
res_34 <- analyze_block_34(d)
res_35 <- analyze_block_35(d)
res_36 <- analyze_block_36(d)
res_37 <- analyze_block_37(d)
res_38 <- analyze_block_38(d)
res_39 <- analyze_block_39(d)
res_40 <- analyze_block_40(d)
res_41 <- analyze_block_41(d)
res_42 <- analyze_block_42(d)
res_43 <- analyze_block_43(d)
res_44 <- analyze_block_44(d)
res_45 <- analyze_block_45(d)
res_46 <- analyze_block_46(d)
res_47 <- analyze_block_47(d)
res_48 <- analyze_block_48(d)
res_49 <- analyze_block_49(d)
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

# Analyze block 1
analyze_block_1 <- function(x) {
  mean_y_g <- tapply(x$y, x$g, mean)
  return(list(mean_y_g = mean_y_g))
}

# Analyze block 2
analyze_block_2 <- function(x) {
  # No changes needed
  return(NULL)
}

# ... (rest of the blocks)

# Analyze block 57
analyze_block_57 <- function(x) {
  mean_y_g <- tapply(x$y, x$g, mean)
  sd_x1 <- sd(x$x1)
  z <- (x$x1 - mean(x$x1)) / sd_x1
  return(list(mean_y_g = mean_y_g, sd_z = sd(z)))
}

# Analyze block 58
analyze_block_58 <- function(x) {
  # Include x2 in the linear model
  m <- lm(y ~ x1 + x2, data = x)
  preds <- predict(m)
  resid <- x$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2, n = nrow(x)))
}

# Analyze block 59
analyze_block_59 <- function(x) {
  mu_x3 <- tapply(x$x3, x$g, mean)
  sdv_x3 <- tapply(x$x3, x$g, sd)
  rng_x3 <- tapply(x$x3, x$g, range)
  return(list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3))
}

# Analyze block 60
analyze_block_60 <- function(x) {
  # Compute group means of y by g (mean, not median)
  mean_y_g <- tapply(x$y, x$g, mean)
  return(list(mean_y_g = mean_y_g))
}

# Analyze block 61
analyze_block_61 <- function(x) {
  sd_x1 <- sd(x$x1)
  z <- (x$x1 - mean(x$x1)) / sd_x1
  return(list(sdz = sd(z), mnz = mean(z)))
}

# Analyze block 62
analyze_block_62 <- function(x) {
  cnt_x1_gt_1 <- sum(x$x1 > 1)
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(x)
  return(list(cnt = cnt_x1_gt_1, prop = prop_x1_gt_1))
}

# Analyze block 63
analyze_block_63 <- function(x) {
  m <- lm(y ~ x1 + x2, data = x)
  preds <- predict(m)
  resid <- x$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  return(list(rmse = rmse, r2 = r2, n = nrow(x)))
}

# Analyze block 64
analyze_block_64 <- function(x) {
  mu_x3 <- tapply(x$x3, x$g, mean)
  sdv_x3 <- tapply(x$x3, x$g, sd)
  rng_x3 <- tapply(x$x3, x$g, range)
  return(list(mu = mu_x3, sdv = sdv_x3, rng = rng_x3))
}

# Analyze block 65
analyze_block_65 <- function(x) {
  # Compute group means of y by g (mean, not median)
  mean_y_g <- tapply(x$y, x$g, mean)
  return(list(mean_y_g = mean_y_g))
}

# Analyze block 66
analyze_block_66 <- function(x) {
  sd_x1 <- sd(x$x1)
  z <- (x$x1 - mean(x$x1)) / sd_x1
  return(list(sdz = sd(z), mnz = mean(z)))
}
