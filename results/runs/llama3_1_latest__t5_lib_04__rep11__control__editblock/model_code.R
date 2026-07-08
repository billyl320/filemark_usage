# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze blocks
res_12 <- analyze_block_12(d)
res_13 <- analyze_block_13(d)
res_14 <- analyze_block_14(d)
res_15 <- analyze_block_15(d)

# Modified block 16: Standardize x1 by dividing by sd(x1) (so sdz == 1).
res_16 <- analyze_block_16(d)

# Modified block 17: Count observations with x1 > 1 (not > 0).
res_17 <- analyze_block_17(d)

# Modified block 18: Include x2 in the linear model (y ~ x1 + x2) for this block.
res_18 <- analyze_block_18(d)

# Modified block 19: Include x2 in the linear model (y ~ x1 + x2) for this block.
res_19 <- analyze_block_19(d)
