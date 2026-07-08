# ---- driver ----
set.seed(42)
d <- make_data()

# Standardize x1 by dividing by sd(x1)
res_16 <- analyze_block_16(d)

# Include x2 in the linear model (y ~ x1 + x2) for this block
res_13 <- analyze_block_13(d)

# Count observations with x1 > 1 (not > 0)
res_17 <- analyze_block_17(d)

# Include x2 in the linear model (y ~ x1 + x2) for this block
res_18 <- analyze_block_18(d)
