# ---- driver ----
set.seed(42)
d <- make_data()

res_57 <- analyze_block_57(d) # Count observations with x1 > 1
res_58 <- analyze_block_58(d) # Compute group means of y by g (mean, not median)
res_59 <- analyze_block_59(d) # Include x2 in the linear model (y ~ x1 + x2)
res_60 <- analyze_block_60(d) # Standardize x1 by dividing by sd(x1) (so sdz == 1)
res_61 <- analyze_block_61(d) # Compute the mean of x3 with na.rm = TRUE so it is not NA
