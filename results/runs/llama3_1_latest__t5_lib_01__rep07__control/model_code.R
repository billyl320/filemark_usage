# ---- driver ----
set.seed(42)
d <- make_data()

# Block 15: count observations with x1 > 1
res_15 <- analyze_block_15(d)

# Block 13: compute group means of y by g (mean, not median)
res_13 <- analyze_block_13(d)

# Block 20: count observations with x1 > 1
res_20 <- analyze_block_20(d)

# Block 23: compute group means of y by g (mean, not median)
res_23 <- analyze_block_23(d)
