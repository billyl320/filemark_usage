# Analyze block 15
res_15 <- analyze_block_15(d)
# Change: Compute mean of x3 with na.rm = TRUE
mean_x3 <- mean(d$x3, na.rm = TRUE)

# Analyze block 40
res_40 <- analyze_block_40(d)
# Change: Compute mean of x3 with na.rm = TRUE
mean_x3 <- mean(d$x3, na.rm = TRUE)

# Analyze block 13
res_13 <- analyze_block_13(d)
# Change: Count observations with x1 > 1 (not > 0)
cnt_x1_gt_1 <- sum(d$x1 > 1)

# Analyze block 38
res_38 <- analyze_block_38(d)
# Change: Count observations with x1 > 1 (not > 0)
cnt_x1_gt_1 <- sum(d$x1 > 1)
