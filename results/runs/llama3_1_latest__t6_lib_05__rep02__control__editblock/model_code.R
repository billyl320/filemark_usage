# ---- driver ----
set.seed(42)
d <- make_data()

# Block 57: Standardize x1 by dividing by sd(x1) (so sdz == 1)
res_57 <- analyze_block_57(d)

# Block 58: Compute the mean of x3 with na.rm = TRUE so it is not NA
res_58 <- analyze_block_58(d)

# Block 59: Count observations with x1 > 1 (not > 0)
res_59 <- analyze_block_59(d)

# Block 60: Standardize x1 by dividing by sd(x1) (so sdz == 1)
res_60 <- analyze_block_60(d)

# Block 62: Include x2 in the linear model (y ~ x1 + x2)
m <- lm(y ~ x1 + x2, data = d)
preds <- predict(m)
resid <- d$y - preds
rmse <- sqrt(mean(resid^2))
r2 <- summary(m)$r.squared
res_62 <- list(rmse = rmse, r2 = r2, n = nrow(d))

# Block 73: Compute the mean of x3 with na.rm = TRUE so it is not NA
res_73 <- analyze_block_73(d)
