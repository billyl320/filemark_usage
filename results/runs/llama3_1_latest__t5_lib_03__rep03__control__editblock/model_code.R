# ---- driver ----
set.seed(42)
d <- make_data()

# Compute mean of x3 with na.rm = TRUE for analyze_block_15 and analyze_block_25
res_15 <- analyze_block_15(d)
res_15$mu_x3_na_rm <- mean(d$x3, na.rm = TRUE)

res_25 <- analyze_block_25(d)
res_25$mu_x3_na_rm <- mean(d$x3, na.rm = TRUE)

# Count observations with x1 > 1 for analyze_block_13 and analyze_block_23
res_13 <- analyze_block_13(d)
res_13$cnt_x1_gt_1 <- sum(d$x1 > 1)

res_23 <- analyze_block_23(d)
res_23$cnt_x1_gt_1 <- sum(d$x1 > 1)
