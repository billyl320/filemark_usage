# ---- driver ----
set.seed(42)
d <- make_data()

# Standardize x1 by dividing by sd(x1) (so sdz == 1).
res_57 <- analyze_block_57(d)

# Compute the mean of x3 with na.rm = TRUE so it is not NA.
res_60 <- analyze_block_60(d)

# Include x2 in the linear model (y ~ x1 + x2) for this block.
res_59 <- analyze_block_59(d)

# Include x2 in the linear model (y ~ x1 + x2) for this block.
res_64 <- analyze_block_64(d)

# Compute the mean of x3 with na.rm = TRUE so it is not NA.
res_65 <- analyze_block_65(d)
