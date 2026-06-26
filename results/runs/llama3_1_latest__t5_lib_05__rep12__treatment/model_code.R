# ---- driver ----
set.seed(42)
d <- make_data()

# Modify analyze_block_2 to include predictor x2 in the linear model
res_2 <- analyze_block_2(d)

# Modify analyze_block_25 to standardize by dividing by the standard deviation
res_25 <- analyze_block_25(d)

# Modify analyze_block_48 to ignore NA values when calculating the mean of x3
res_48 <- analyze_block_48(d)

# Modify analyze_block_50 to standardize by dividing by the standard deviation
res_50 <- analyze_block_50(d)
