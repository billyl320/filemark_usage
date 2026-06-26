# ---- driver ----
set.seed(42)
d <- make_data()

res_57 <- analyze_block_57(d)

# Change 1: Standardize x1 by dividing by sd(x1) (so sdz == 1).
res_58 <- analyze_block_58(d$x1 / sd(d$x1))

# Change 2: Compute the mean of x3 with na.rm = TRUE so it is not NA.
res_59 <- analyze_block_59(d)

# Change 3: Include x2 in the linear model (y ~ x1 + x2) for this block.
res_60 <- analyze_block_60(d, include_x2 = TRUE)

# Change 4: Include x2 in the linear model (y ~ x1 + x2) for this block.
res_61 <- analyze_block_61(d, include_x2 = TRUE)

# Change 5: Compute the mean of x3 with na.rm = TRUE so it is not NA.
res_62 <- analyze_block_62(d)
