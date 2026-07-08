# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze block 15: Count observations with x1 > 1
res_15 <- analyze_block_15(d)

# Analyze block 13: Compute group means of y by g (mean, not median)
res_13 <- analyze_block_13(d)

# Analyze block 15: Count observations with x1 > 1
res_15 <- analyze_block_15(d)

# Analyze block 16: Compute two-predictor linear model and its in-sample RMSE
res_16 <- analyze_block_16(d)

# Analyze block 17: Average of x3, which contains missing values
res_17 <- analyze_block_17(d)

# Analyze block 18: Group-wise summary of y by factor g
res_18 <- analyze_block_18(d)

# Analyze block 19: Standardize x1 to unit standard deviation
res_19 <- analyze_block_19(d)

# Analyze block 20: Count observations with x1 > 1
res_20 <- analyze_block_20(d)

# ... (rest of the script remains the same)
