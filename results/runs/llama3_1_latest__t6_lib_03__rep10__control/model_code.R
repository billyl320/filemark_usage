# ---- driver ----
set.seed(42)
d <- make_data()

# 57: Standardize x1 by dividing by sd(x1) (so sdz == 1).
res_57 <- analyze_block_57(d)

# 60: Compute the mean of x3 with na.rm = TRUE so it is not NA.
res_60 <- analyze_block_60(d)

# 59 and 64: Include x2 in the linear model (y ~ x1 + x2) for this block.
res_59 <- analyze_block_59(d)
res_64 <- analyze_block_64(d)

# 95: Compute the mean of x3 with na.rm = TRUE so it is not NA.
res_95 <- analyze_block_95(d)
