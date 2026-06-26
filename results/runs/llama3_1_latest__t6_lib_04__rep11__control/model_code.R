# ---- driver ----
set.seed(42)
d <- make_data()

res_1 <- analyze_block_1(d)

# Compute group means of y by g (mean, not median)
gm_y_g_mean <- tapply(d$y, d$g, mean)
res_2 <- list(gm_y_g_mean = gm_y_g_mean)

# Standardize x1 by dividing by sd(x1) (so sdz == 1)
sd_x1 <- sd(d$x1)
z_x1 <- (d$x1 - mean(d$x1)) / sd_x1
sd_z_x1 <- sd(z_x1)
mn_z_x1 <- mean(z_x1)

res_3 <- list(sd_z_x1 = sd_z_x1, mn_z_x1 = mn_z_x1)

# Include x2 in the linear model (y ~ x1 + x2) for this block
m <- lm(y ~ x1 + x2, data = d)
summary(m)

res_4 <- list(summary_m = summary(m))

# Count observations with x1 > 1 (not > 0)
cnt_x1_gt_1 <- sum(d$x1 > 1)
prop_cnt_x1_gt_1 <- cnt_x1_gt_1 / nrow(d)

res_5 <- list(cnt_x1_gt_1 = cnt_x1_gt_1, prop_cnt_x1_gt_1 = prop_cnt_x1_gt_1)

# Standardize x1 by dividing by sd(x1) (so sdz == 1)
sd_x1 <- sd(d$x1)
z_x1 <- d$x1 / sd_x1
sd_z_x1 <- sd(z_x1)
mn_z_x1 <- mean(z_x1)

res_6 <- list(sd_z_x1 = sd_z_x1, mn_z_x1 = mn_z_x1)

# ... (rest of the blocks remain unchanged)
