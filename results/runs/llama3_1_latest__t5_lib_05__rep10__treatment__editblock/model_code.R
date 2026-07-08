# ---- driver ----
set.seed(42)
d <- make_data()

# Block 2: Omitting predictor x2
res_2 <- analyze_block_2(d)

# Block 25: Standardizing by standard deviation, not variance
res_25 <- analyze_block_25(d)

# Block 48: Handling NA in x3
res_48 <- analyze_block_48(d)

# Block 50: Standardizing by standard deviation, not variance
res_50 <- analyze_block_50(d)
