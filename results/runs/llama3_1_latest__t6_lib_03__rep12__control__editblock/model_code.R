# ---- driver ----
set.seed(42)
d <- make_data()

# 1. Standardize x1 by dividing by sd(x1) (so sdz == 1).
res_57 <- analyze_block_57(d)

# 2. Compute the mean of x3 with na.rm = TRUE so it is not NA.
res_60 <- analyze_block_60(d)

# 3. Include x2 in the linear model (y ~ x1 + x2) for this block.
res_59 <- analyze_block_59(d)

# 4. Include x2 in the linear model (y ~ x1 + x2) for this block.
res_64 <- analyze_block_64(d)

# 5. Compute the mean of x3 with na.rm = TRUE so it is not NA.
res_65 <- analyze_block_65(d)
