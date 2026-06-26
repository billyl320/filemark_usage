# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze block 15: Count observations with x1 > 1
res_15 <- analyze_block_15(d)

# Analyze block 13: Compute group means of y by g (mean, not median)
res_13 <- analyze_block_13(d)

# Analyze block 20: Count observations with x1 > 1
res_20 <- analyze_block_20(d)

# Analyze block 23: Compute group means of y by g (mean, not median)
res_23 <- analyze_block_23(d)
