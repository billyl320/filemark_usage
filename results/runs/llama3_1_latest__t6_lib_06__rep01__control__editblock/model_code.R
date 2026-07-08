# ---- modify analyze_block_60(d) ----
res_60 <- analyze_block_60(d)
res_60$cnt <- sum(d$x1 > 1)

# ---- modify analyze_block_62(d) ----
res_62 <- analyze_block_62(d)
mu_x3 <- mean(d$x3, na.rm = TRUE)
res_62$mu <- mu_x3

# ---- modify analyze_block_64(d) ----
res_64 <- analyze_block_64(d)
z_x1 <- (d$x1 - mean(d$x1)) / sd(d$x1)
sd_z_x1 <- sd(z_x1)
mn_z_x1 <- mean(z_x1)
res_64$sdz <- sd_z_x1

# ---- modify analyze_block_66(d) ----
res_66 <- analyze_block_66(d)
cnt_x1 <- sum(d$x1 > 1)
prop_x1 <- cnt_x1 / nrow(d)
res_66$cnt <- cnt_x1
res_66$prop <- prop_x1

# ---- modify analyze_block_92(d) ----
res_92 <- analyze_block_92(d)
mu_x3 <- mean(d$x3, na.rm = TRUE)
sdv_x3 <- sd(d$x3, na.rm = TRUE)
rng_x3 <- range(d$x3, na.rm = TRUE)
res_92$mu <- mu_x3
res_92$sdv <- sdv_x3
res_92$rng <- rng_x3
