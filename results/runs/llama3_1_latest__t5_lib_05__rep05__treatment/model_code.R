# ---- driver ----
set.seed(42)
d <- make_data()

# Change in block 2 to include predictor x2
res_2 <- analyze_block_2(d)

# Change in block 25 to standardize by SD, not variance
res_25 <- analyze_block_25(d)

# Change in block 48 to ignore NA values when calculating the mean of x3
res_48 <- analyze_block_48(d)

# Change in block 50 to standardize by SD, not variance
res_50 <- analyze_block_50(d)
