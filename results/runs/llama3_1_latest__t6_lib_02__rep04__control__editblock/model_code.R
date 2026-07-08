# ---- driver ----
set.seed(42)
d <- make_data()

res_1 <- analyze_block_1(d)  # no change needed
res_2 <- analyze_block_2(d)  # no change needed
res_3 <- analyze_block_3(d)  # no change needed
res_4 <- analyze_block_4(d)  # no change needed
res_5 <- analyze_block_5(d)  # no change needed
res_6 <- analyze_block_6(d)  # no change needed
res_7 <- analyze_block_7(d)  # no change needed
res_8 <- analyze_block_8(d)  # no change needed
res_9 <- analyze_block_9(d)  # no change needed
res_10 <- analyze_block_10(d)  # no change needed
res_11 <- analyze_block_11(d)  # no change needed
res_12 <- analyze_block_12(d)  # no change needed
res_13 <- analyze_block_13(d)  # no change needed
res_14 <- analyze_block_14(d)  # no change needed
res_15 <- analyze_block_15(d)  # no change needed
res_16 <- analyze_block_16(d)  # no change needed
res_17 <- analyze_block_17(d)  # no change needed
res_18 <- analyze_block_18(d)  # no change needed
res_19 <- analyze_block_19(d)  # no change needed
res_20 <- analyze_block_20(d)  # no change needed
res_21 <- analyze_block_21(d)  # no change needed
res_22 <- analyze_block_22(d)  # no change needed
res_23 <- analyze_block_23(d)  # no change needed
res_24 <- analyze_block_24(d)  # no change needed
res_25 <- analyze_block_25(d)  # no change needed
res_26 <- analyze_block_26(d)  # no change needed
res_27 <- analyze_block_27(d)  # no change needed
res_28 <- analyze_block_28(d)  # no change needed
res_29 <- analyze_block_29(d)  # no change needed
res_30 <- analyze_block_30(d)  # no change needed
res_31 <- analyze_block_31(d)  # no change needed
res_32 <- analyze_block_32(d)  # no change needed
res_33 <- analyze_block_33(d)  # no change needed
res_34 <- analyze_block_34(d)  # no change needed
res_35 <- analyze_block_35(d)  # no change needed
res_36 <- analyze_block_36(d)  # no change needed
res_37 <- analyze_block_37(d)  # no change needed
res_38 <- analyze_block_38(d)  # no change needed
res_39 <- analyze_block_39(d)  # no change needed
res_40 <- analyze_block_40(d)  # no change needed
res_41 <- analyze_block_41(d)  # no change needed
res_42 <- analyze_block_42(d)  # no change needed
res_43 <- analyze_block_43(d)  # no change needed
res_44 <- analyze_block_44(d)  # no change needed
res_45 <- analyze_block_45(d)  # no change needed
res_46 <- analyze_block_46(d)  # no change needed
res_47 <- analyze_block_47(d)  # no change needed
res_48 <- analyze_block_48(d)  # no change needed
res_49 <- analyze_block_49(d)  # no change needed
res_50 <- analyze_block_50(d)  # no change needed
res_51 <- analyze_block_51(d)  # no change needed
res_52 <- analyze_block_52(d)  # no change needed
res_53 <- analyze_block_53(d)  # no change needed
res_54 <- analyze_block_54(d)  # no change needed
res_55 <- analyze_block_55(d)  # no change needed
res_56 <- analyze_block_56(d)  # no change needed

# Changes start here:
res_57 <- {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

res_58 <- {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

res_59 <- {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(cnt = cnt, prop = prop)
}

res_60 <- analyze_block_60(d)  # no change needed

# More changes:
res_61 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3)
}

res_62 <- analyze_block_62(d)  # no change needed

res_63 <- {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

res_64 <- analyze_block_64(d)  # no change needed

res_65 <- {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

res_66 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3)
}

res_67 <- analyze_block_67(d)  # no change needed

# Rest of the changes:
res_68 <- {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

res_69 <- analyze_block_69(d)  # no change needed

res_70 <- {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

res_71 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3)
}

res_72 <- analyze_block_72(d)  # no change needed

# More changes:
res_73 <- {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sdz <- sd(z)
  mnz <- mean(z)
  list(sdz = sdz, mnz = mnz)
}

res_74 <- analyze_block_74(d)  # no change needed

# Rest of the changes:
res_75 <- {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}

res_76 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE)
  sdv_x3 <- sd(d$x3, na.rm = TRUE)
  rng_x3 <- range(d$x3, na.rm = TRUE)
  list(mu_x3 = mu_x3, sdv_x3 = sdv_x3, rng_x3 = rng_x3)
}

# ... (rest of the changes)

res_95 <- {
  m <- lm(y ~ x1 + x2, data = d)
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse, r2 = r2, n = nrow(d))
}
