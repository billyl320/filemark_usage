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

# Changes start here

res_12 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE) # Compute mean of x3 with na.rm = TRUE
  list(mu_x1 = mean(d$x1), 
       sd_x1 = sd(d$x1),
       mu_y = mean(d$y),
       mu_x2 = mean(d$x2),
       mu_x3 = mu_x3,
       n_obs = nrow(d))
}

res_13 <- {
  gm_y_g <- tapply(d$y, d$g, mean) # Compute group means of y by g (mean)
  list(gm_y_g = gm_y_g, 
       counts_g = table(d$g))
}

res_14 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1) # Standardize x1
  list(sdz = sd(z_x1), 
       mnz = mean(z_x1))
}

res_15 <- {
  cnt_x1_gt_1 <- sum(d$x1 > 1) # Count observations with x1 > 1
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  list(cnt_x1_gt_1 = cnt_x1_gt_1, 
       prop_x1_gt_1 = prop_x1_gt_1)
}

res_16 <- {
  m <- lm(y ~ x1 + x2, data = d) # Linear model with x2
  preds <- predict(m)
  resid <- d$y - preds
  rmse <- sqrt(mean(resid^2))
  r2 <- summary(m)$r.squared
  list(rmse = rmse,
       r2 = r2,
       n_obs = nrow(d))
}

# Rest of the blocks remain unchanged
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
