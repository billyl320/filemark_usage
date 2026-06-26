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
  list(sdz_x1 = sd(z_x1), 
       mnz_x1 = mean(z_x1))
}

res_15 <- {
  cnt_x1_gt_1 <- sum(d$x1 > 1) # Count observations with x1 > 1
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  list(cnt_x1_gt_1 = cnt_x1_gt_1, 
       prop_x1_gt_1 = prop_x1_gt_1)
}

res_16 <- {
  m_lm <- lm(y ~ x1 + x2, data = d) # Linear model with x2
  list(rmse_lm = sqrt(mean(resid(m_lm)^2)), 
       r2_lm = summary(m_lm)$r.squared,
       n_obs_lm = nrow(d))
}

res_17 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE) # Compute mean of x3 with na.rm = TRUE
  list(mu_x1 = mean(d$x1), 
       sd_x1 = sd(d$x1),
       mu_y = mean(d$y),
       mu_x2 = mean(d$x2),
       mu_x3 = mu_x3,
       n_obs = nrow(d))
}

res_18 <- {
  gm_y_g <- tapply(d$y, d$g, mean) # Compute group means of y by g (mean)
  list(gm_y_g = gm_y_g, 
       counts_g = table(d$g))
}

res_19 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1) # Standardize x1
  list(sdz_x1 = sd(z_x1), 
       mnz_x1 = mean(z_x1))
}

res_20 <- {
  cnt_x1_gt_1 <- sum(d$x1 > 1) # Count observations with x1 > 1
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  list(cnt_x1_gt_1 = cnt_x1_gt_1, 
       prop_x1_gt_1 = prop_x1_gt_1)
}

res_21 <- {
  m_lm <- lm(y ~ x1 + x2, data = d) # Linear model with x2
  list(rmse_lm = sqrt(mean(resid(m_lm)^2)), 
       r2_lm = summary(m_lm)$r.squared,
       n_obs_lm = nrow(d))
}

res_22 <- {
  mu_x3 <- mean(d$x3, na.rm = TRUE) # Compute mean of x3 with na.rm = TRUE
  list(mu_x1 = mean(d$x1), 
       sd_x1 = sd(d$x1),
       mu_y = mean(d$y),
       mu_x2 = mean(d$x2),
       mu_x3 = mu_x3,
       n_obs = nrow(d))
}

res_23 <- {
  gm_y_g <- tapply(d$y, d$g, mean) # Compute group means of y by g (mean)
  list(gm_y_g = gm_y_g, 
       counts_g = table(d$g))
}

res_24 <- {
  z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1) # Standardize x1
  list(sdz_x1 = sd(z_x1), 
       mnz_x1 = mean(z_x1))
}

res_25 <- {
  cnt_x1_gt_1 <- sum(d$x1 > 1) # Count observations with x1 > 1
  prop_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)
  list(cnt_x1_gt_1 = cnt_x1_gt_1, 
       prop_x1_gt_1 = prop_x1_gt_1)
}

res_26 <- {
  m_lm <- lm(y ~ x1 + x2, data = d) # Linear model with x2
  list(rmse_lm = sqrt(mean(resid(m_lm)^2)), 
       r2_lm = summary(m_lm)$r.squared,
       n_obs_lm = nrow(d))
}

# Changes end here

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

# Print results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(res_6)
print(res_7)
print(res_8)
print(res_9)
print(res_10)
print(res_11)
print(res_12)
print(res_13)
print(res_14)
print(res_15)
print(res_16)
print(res_17)
print(res_18)
print(res_19)
print(res_20)
print(res_21)
print(res_22)
print(res_23)
print(res_24)
print(res_25)
print(res_26)
print(res_27)
print(res_28)
print(res_29)
print(res_30)
print(res_31)
print(res_32)
print(res_33)
print(res_34)
print(res_35)
print(res_36)
print(res_37)
print(res_38)
print(res_39)
print(res_40)
print(res_41)
print(res_42)
print(res_43)
print(res_44)
print(res_45)
print(res_46)
print(res_47)
print(res_48)
print(res_49)
print(res_50)
print(res_51)
print(res_52)
print(res_53)
print(res_54)
print(res_55)
