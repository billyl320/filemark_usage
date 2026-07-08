# ---- driver ----
set.seed(42)
d <- make_data()

res_95 <- analyze_block_95(d) # Count observations with x1 > 1 (not > 0).
res_58 <- analyze_block_58(d) # Compute group means of y by g (mean, not median).
res_61 <- analyze_block_61(d) # Include x2 in the linear model (y ~ x1 + x2) for this block.
res_59 <- analyze_block_59(d) # Standardize x1 by dividing by sd(x1) (so sdz == 1).
res_57 <- analyze_block_57(d) # Compute the mean of x3 with na.rm = TRUE so it is not NA.

# ... rest of your code remains the same ...
