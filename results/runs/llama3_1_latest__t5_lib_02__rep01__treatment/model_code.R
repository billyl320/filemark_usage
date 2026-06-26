# ---- driver ----
set.seed(42)
d <- make_data()

# Changes based on feedback:
res_1 <- analyze_block_1(d)  # No change needed
res_2 <- analyze_block_2(d)  # No change needed
res_3 <- analyze_block_3(d)  # No change needed
res_4 <- analyze_block_4(d)  # No change needed
res_5 <- analyze_block_5(d)  # No change needed
res_6 <- analyze_block_6(d)  # No change needed
res_7 <- analyze_block_7(d)  # No change needed
res_8 <- analyze_block_8(d)  # No change needed
res_9 <- analyze_block_9(d)  # No change needed
res_10 <- analyze_block_10(d)  # No change needed
res_11 <- analyze_block_11(d)  # No change needed
res_12 <- analyze_block_12(d)  # No change needed
res_13 <- analyze_block_13(d)  # No change needed
res_14 <- analyze_block_14(d)  # No change needed
res_15 <- analyze_block_15(d)  # No change needed

# Change in res_16:
res_16 <- analyze_block_16(d)
mu_x3 <- mean(d$x3, na.rm = TRUE)  # Use na.rm to handle NA values
res_16$mu_x3 <- mu_x3

# Change in res_17:
res_17 <- analyze_block_17(d)

# Change in res_18:
res_18 <- analyze_block_18(d)

# Change in res_19:
res_19 <- analyze_block_19(d)
cnt_x1_gt_1 <- sum(d$x1 > 1)  # Count x1 > 1
res_19$cnt_x1_gt_1 <- cnt_x1_gt_1

# Change in res_20:
res_20 <- analyze_block_20(d)

# Change in res_21:
res_21 <- analyze_block_21(d)

# Change in res_22:
res_22 <- analyze_block_22(d)

# Change in res_23:
res_23 <- analyze_block_23(d)

# Change in res_24:
res_24 <- analyze_block_24(d)
cnt_x1_gt_1 <- sum(d$x1 > 1)  # Count x1 > 1
res_24$cnt_x1_gt_1 <- cnt_x1_gt_1

# Change in res_25:
res_25 <- analyze_block_25(d)

# Change in res_26:
res_26 <- analyze_block_26(d)
mu_x3 <- mean(d$x3, na.rm = TRUE)  # Use na.rm to handle NA values
res_26$mu_x3 <- mu_x3

# Change in res_27:
res_27 <- analyze_block_27(d)

# Change in res_28:
res_28 <- analyze_block_28(d)

# Change in res_29:
res_29 <- analyze_block_29(d)
cnt_x1_gt_1 <- sum(d$x1 > 1)  # Count x1 > 1
res_29$cnt_x1_gt_1 <- cnt_x1_gt_1

# Change in res_30:
res_30 <- analyze_block_30(d)

# Change in res_31:
res_31 <- analyze_block_31(d)
mu_x3 <- mean(d$x3, na.rm = TRUE)  # Use na.rm to handle NA values
res_31$mu_x3 <- mu_x3

# Change in res_32:
res_32 <- analyze_block_32(d)

# Change in res_33:
res_33 <- analyze_block_33(d)

# Change in res_34:
res_34 <- analyze_block_34(d)
cnt_x1_gt_1 <- sum(d$x1 > 1)  # Count x1 > 1
res_34$cnt_x1_gt_1 <- cnt_x1_gt_1

# Change in res_35:
res_35 <- analyze_block_35(d)

# Change in res_36:
res_36 <- analyze_block_36(d)
mu_x3 <- mean(d$x3, na.rm = TRUE)  # Use na.rm to handle NA values
res_36$mu_x3 <- mu_x3

# Change in res_37:
res_37 <- analyze_block_37(d)

# Change in res_38:
res_38 <- analyze_block_38(d)

# Change in res_39:
res_39 <- analyze_block_39(d)
cnt_x1_gt_1 <- sum(d$x1 > 1)  # Count x1 > 1
res_39$cnt_x1_gt_1 <- cnt_x1_gt_1

# Change in res_40:
res_40 <- analyze_block_40(d)

# Change in res_41:
res_41 <- analyze_block_41(d)
mu_x3 <- mean(d$x3, na.rm = TRUE)  # Use na.rm to handle NA values
res_41$mu_x3 <- mu_x3

# Change in res_42:
res_42 <- analyze_block_42(d)

# Change in res_43:
res_43 <- analyze_block_43(d)

# Change in res_44:
res_44 <- analyze_block_44(d)
cnt_x1_gt_1 <- sum(d$x1 > 1)  # Count x1 > 1
res_44$cnt_x1_gt_1 <- cnt_x1_gt_1

# Change in res_45:
res_45 <- analyze_block_45(d)

# Change in res_46:
res_46 <- analyze_block_46(d)
mu_x3 <- mean(d$x3, na.rm = TRUE)  # Use na.rm to handle NA values
res_46$mu_x3 <- mu_x3

# Change in res_47:
res_47 <- analyze_block_47(d)

# Change in res_48:
res_48 <- analyze_block_48(d)

# Change in res_49:
res_49 <- analyze_block_49(d)
cnt_x1_gt_1 <- sum(d$x1 > 1)  # Count x1 > 1
res_49$cnt_x1_gt_1 <- cnt_x1_gt_1

# Change in res_50:
res_50 <- analyze_block_50(d)

# Change in res_51:
res_51 <- analyze_block_51(d)
mu_x3 <- mean(d$x3, na.rm = TRUE)  # Use na.rm to handle NA values
res_51$mu_x3 <- mu_x3

# Change in res_52:
res_52 <- analyze_block_52(d)

# Change in res_53:
res_53 <- analyze_block_53(d)

# Change in res_54:
res_54 <- analyze_block_54(d)
cnt_x1_gt_1 <- sum(d$x1 > 1)  # Count x1 > 1
res_54$cnt_x1_gt_1 <- cnt_x1_gt_1

# Change in res_55:
res_55 <- analyze_block_55(d)

print(res_15)
