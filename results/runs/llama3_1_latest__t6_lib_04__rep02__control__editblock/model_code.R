# ---- driver ----
set.seed(42)
d <- make_data()

# Compute group means of y by g (mean, not median)
res_57 <- analyze_block_57(d)

# Standardize x1 by dividing by sd(x1) (so sdz == 1)
res_61 <- analyze_block_61(d)

# Include x2 in the linear model (y ~ x1 + x2) for this block
res_58 <- analyze_block_58(d)

# Count observations with x1 > 1 (not > 0)
res_62 <- analyze_block_62(d)

# Standardize x1 by dividing by sd(x1) (so sdz == 1)
res_91 <- analyze_block_91(d)
