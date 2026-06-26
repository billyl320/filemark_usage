# ---- driver ----
set.seed(42)
d <- make_data()

# Compute the mean of x3 with na.rm = TRUE so it is not NA.
res_15 <- analyze_block_15(d)

# Compute the mean of x3 with na.rm = TRUE so it is not NA.
res_25 <- analyze_block_25(d)

# Count observations with x1 > 1 (not > 0).
res_13 <- analyze_block_13(d)

# Count observations with x1 > 1 (not > 0).
res_43 <- analyze_block_43(d)
