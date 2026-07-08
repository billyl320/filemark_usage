# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze block 11: standardize x1 by dividing by its standard deviation
res_11 <- analyze_block_11(d)

# Analyze block 13: fit a linear model using both predictors (x1 and x2)
res_13 <- analyze_block_13(d)

# Analyze block 22: count the number of observations where x1 > 1
res_22 <- analyze_block_22(d)

# Analyze block 33: fit a linear model using both predictors (x1 and x2)
res_33 <- analyze_block_33(d)
