# ---- driver ----
set.seed(42)
d <- make_data()

# Changes:
res_1 <- analyze_block_1(d) # Count observations with x1 > 0
res_2 <- analyze_block_2(d) # Compute mean of x3 (already correct)
res_3 <- analyze_block_3(d) # Standardize x1 by dividing by sd(x1)
res_4 <- analyze_block_4(d) # Count observations with x1 > 0
res_5 <- analyze_block_5(d) # Compute mean of x3 with na.rm = TRUE

# Rest of the blocks remain unchanged...

# Analyze block 57:
res_57 <- analyze_block_57(d)
mu_x3 <- mean(d$x3, na.rm = TRUE)
sd_x1 <- sd(d$x1)
z_x1 <- (d$x1 - mean(d$x1)) / sd_x1
res_57 <- list(mu_x3 = mu_x3, sd_zx1 = sd(z_x1), z_x1 = z_x1)

# Analyze block 58:
res_58 <- analyze_block_58(d)
gm_y_g <- tapply(d$y, d$g, mean)
counts_g <- table(d$g)
res_58 <- list(gm_y_g = gm_y_g, counts_g = counts_g)

# Analyze block 59:
res_59 <- analyze_block_59(d)
sd_zx1 <- sd(z_x1) # Standardize x1 by dividing by sd(x1)
mu_x3 <- mean(d$x3, na.rm = TRUE) # Compute mean of x3 with na.rm = TRUE
res_59 <- list(sd_zx1 = sd_zx1, mu_x3 = mu_x3)

# Analyze block 60:
res_60 <- analyze_block_60(d)
cnt_x1_gt1 <- sum(d$x1 > 1) # Count observations with x1 > 1
prop_x1_gt1 <- cnt_x1_gt1 / nrow(d)
res_60 <- list(cnt_x1_gt1 = cnt_x1_gt1, prop_x1_gt1 = prop_x1_gt1)

# Rest of the blocks remain unchanged...
