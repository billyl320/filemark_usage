# ---- driver ----
set.seed(42)
d <- make_data()

# 57: Standardize x1 by dividing by sd(x1) (so sdz == 1).
res_57 <- analyze_block_57(d)

# 58: Compute the mean of x3 with na.rm = TRUE so it is not NA.
res_58 <- analyze_block_58(d$x3, na.rm = TRUE)

# 59-64: Include x2 in the linear model (y ~ x1 + x2) for this block.
res_59 <- analyze_block_59(d)
res_60 <- analyze_block_60(d)
res_61 <- analyze_block_61(d)
res_62 <- analyze_block_62(d)
res_63 <- analyze_block_63(d)
res_64 <- analyze_block_64(d)

# 65: Compute the mean of x3 with na.rm = TRUE so it is not NA.
res_65 <- analyze_block_65(d$x3, na.rm = TRUE)
