# ---- driver ----
set.seed(42)
d <- make_data()

# Change 1: Standardize x1 by dividing by its standard deviation in block 2
res_2 <- analyze_block_2(d)

# Change 2: Use na.rm = TRUE to compute mean of x3 with missing values in block 5
res_5 <- analyze_block_5(d)

# Change 3: Add predictor x2 to the model in block 44
res_44 <- analyze_block_44(d)

# Change 4: Add predictor x2 to the model in block 89
res_89 <- analyze_block_89(d)

# Change 5: Use na.rm = TRUE to compute mean of x3 with missing values in block 95
res_95 <- analyze_block_95(d)
