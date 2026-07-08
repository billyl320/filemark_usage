# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze blocks 5 and 13
res_5 <- analyze_block_5(d) # Count observations with x1 > 1
res_13 <- analyze_block_13(d) # Compute group means of y by g (mean)

# Analyze blocks 15 and 23
res_15 <- analyze_block_15(d) # Count observations with x1 > 1
res_23 <- analyze_block_23(d) # Compute group means of y by g (mean)
