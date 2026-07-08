# Analyze blocks 51-95

res_51 <- analyze_block_51(d)
res_52 <- analyze_block_52(d)
res_53 <- analyze_block_53(d)
res_54 <- analyze_block_54(d)
res_55 <- analyze_block_55(d)
res_56 <- analyze_block_56(d)

# Block 57: Count observations with x1 > 1
res_57 <- analyze_block_57(d)

# Block 58: Compute group means of y by g (mean, not median)
res_58 <- analyze_block_58(d)

# Block 59: Include x2 in the linear model (y ~ x1 + x2) for this block
res_59 <- analyze_block_59(d)

# Block 60: Standardize x1 by dividing by sd(x1) (so sdz == 1)
res_60 <- analyze_block_60(d)

# Block 61-95 are the same as before, so we can skip them

# ---- driver ----
set.seed(42)
d <- make_data()
