# ---- driver ----
set.seed(42)
d <- make_data()

# Block 14: Count observations with x1 > 1
res_14 <- analyze_block_14(d)

# Block 16: Compute mean of x3 with na.rm = TRUE
res_16 <- analyze_block_16(d)

# Block 24: Count observations with x1 > 1
res_24 <- analyze_block_24(d)

# Block 32: Compute group means of y by g (mean, not median)
res_32 <- analyze_block_32(d)
