# ---- driver ----
set.seed(42)
d <- make_data()

# Apply requested changes
res_5 <- analyze_block_5(d)  # Changed to use means instead of medians
res_11 <- analyze_block_11(d)  # Standardized by SD, not variance
res_33 <- analyze_block_33(d)  # Added x2 as predictor in the model
res_77 <- analyze_block_77(d)  # Counted x1 > 1 instead of x1 > 0
res_86 <- analyze_block_86(d)  # Standardized by SD, not variance

# Rest of the code remains the same
