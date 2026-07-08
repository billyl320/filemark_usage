# ---- driver ----
set.seed(42)
d <- make_data()

res_57 <- analyze_block_57(d)
res_58 <- analyze_block_58(d)
res_59 <- analyze_block_59(d)

# Compute group means of y by g (mean, not median)
gm_1 <- tapply(d$y, d$g, mean)
counts_1 <- table(d$g)
res_60 <- list(gm = gm_1, counts = counts_1)

# Standardize x1 by dividing by sd(x1) (so sdz == 1)
z_2 <- (d$x1 - mean(d$x1)) / sd(d$x1)
sdz_2 <- sd(z_2)
mnz_2 <- mean(z_2)
res_61 <- list(sdz = sdz_2, mnz = mnz_2)

# Include x2 in the linear model (y ~ x1 + x2) for this block
m_3 <- lm(y ~ x1 + x2, data = d)
preds_3 <- predict(m_3)
resid_3 <- residuals(m_3)
rmse_3 <- sqrt(mean(resid_3^2))
r2_3 <- summary(m_3)$r.squared
n_3 <- nrow(d)
res_62 <- list(rmse = rmse_3, r2 = r2_3, n = n_3)

# Count observations with x1 > 1 (not > 0)
cnt_4 <- sum(d$x1 > 1)
prop_4 <- cnt_4 / nrow(d)
res_63 <- list(cnt = cnt_4, prop = prop_4)

# Standardize x1 by dividing by sd(x1) (so sdz == 1)
z_5 <- (d$x1 - mean(d$x1)) / sd(d$x1)
sdz_5 <- sd(z_5)
mnz_5 <- mean(z_5)
res_64 <- list(sdz = sdz_5, mnz = mnz_5)

# Other blocks remain the same
