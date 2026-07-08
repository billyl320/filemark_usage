# ---- driver ----
set.seed(42)
d <- make_data()

res_57 <- analyze_block_57(d)
res_58 <- analyze_block_58(d)
res_59 <- analyze_block_59(d)
res_60 <- analyze_block_60(d)
res_61 <- analyze_block_61(d)

# Standardize x1 by dividing by sd(x1) (so sdz == 1)
d$x1_std <- d$x1 / sd(d$x1, na.rm = TRUE)

# Compute the mean of x3 with na.rm = TRUE so it is not NA
res_62 <- analyze_block_62(d)
res_63 <- analyze_block_63(d)
res_64 <- analyze_block_64(d)

# Include x2 in the linear model (y ~ x1 + x2) for this block
res_65 <- analyze_block_65(d)
res_66 <- analyze_block_66(d)

# Compute the mean of x3 with na.rm = TRUE so it is not NA
res_67 <- analyze_block_67(d)
res_68 <- analyze_block_68(d)
res_69 <- analyze_block_69(d)
