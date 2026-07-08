# ---- driver ----
set.seed(42)
d <- make_data()

res_57 <- analyze_block_57(d) # Standardize x1 by dividing by sd(x1) (so sdz == 1).
res_57$x1_std <- res_57$x1 / sd(res_57$x1)

res_60 <- analyze_block_60(d) # Compute the mean of x3 with na.rm = TRUE so it is not NA.
res_60$mu_x3 <- mean(res_60$x3, na.rm = TRUE)

res_59 <- analyze_block_59(d) # Include x2 in the linear model (y ~ x1 + x2) for this block.
res_59$m <- lm(y ~ x1 + x2, data = res_59$d)

res_64 <- analyze_block_64(d) # Include x2 in the linear model (y ~ x1 + x2) for this block.
res_64$m <- lm(y ~ x1 + x2, data = res_64$d)

res_65 <- analyze_block_65(d) # Compute the mean of x3 with na.rm = TRUE so it is not NA.
res_65$mu_x3 <- mean(res_65$x3, na.rm = TRUE)
