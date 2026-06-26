# ---- driver ----
set.seed(42)
d <- make_data()
res_57 <- analyze_block_57(d)  # Standardize x1 by dividing by sd(x1)
res_58 <- analyze_block_58(d)  # Compute mean of x3 with na.rm = TRUE
res_59 <- analyze_block_59(d)  # Include x2 in the linear model (y ~ x1 + x2)
res_60 <- analyze_block_60(d)  # Include x2 in the linear model (y ~ x1 + x2)
res_61 <- analyze_block_61(d)  # Compute mean of x3 with na.rm = TRUE
