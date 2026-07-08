# Analyze blocks 50-95
set.seed(42)
d <- make_data()

# Block 51: Count observations with x1 > 1 (not > 0).
res_51 <- analyze_block_51(d)

# Block 52: Compute group means of y by g (mean, not median).
res_52 <- analyze_block_52(d)

# Block 53: Include x2 in the linear model (y ~ x1 + x2) for this block.
res_53 <- analyze_block_53(d)

# Block 54: Standardize x1 by dividing by sd(x1) (so sdz == 1).
res_54 <- analyze_block_54(d)

# Block 55: Compute the mean of x3 with na.rm = TRUE so it is not NA.
res_55 <- analyze_block_55(d)
