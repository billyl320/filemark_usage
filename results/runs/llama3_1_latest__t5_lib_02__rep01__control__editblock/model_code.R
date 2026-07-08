# ---- driver ----
set.seed(42)
d <- make_data()

# Change 1: Count observations with x1 > 1 (not > 0) in analyze_block_14 and analyze_block_54
res_14 <- analyze_block_14(d)
res_54 <- analyze_block_54(d)

# Change 2: Compute the mean of x3 with na.rm = TRUE so it is not NA in analyze_block_41
res_41 <- analyze_block_41(d)

# Change 3: Count observations with x1 > 1 (not > 0) in analyze_block_49
res_49 <- analyze_block_49(d)

# Change 4: Compute group means of y by g (mean, not median) in analyze_block_12 and analyze_block_52
res_12 <- analyze_block_12(d)
res_52 <- analyze_block_52(d)
