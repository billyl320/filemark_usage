# ---- driver ----
set.seed(42)
d <- make_data()

# Block 2: Linear model with x1 and x2 predictors
res_2 <- analyze_block_2(d)

# Block 25: Standardize x1 predictor
res_25 <- analyze_block_25(d$x1, sd(d$x1))

# Block 48: Average of x3 predictor
res_48 <- analyze_block_48(d)

# Block 50: Standardize x1 predictor
res_50 <- analyze_block_50(d$x1, sd(d$x1))
