# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze blocks 15 and 18
res_15 <- analyze_block_15(d) # Count observations with x1 > 1
res_18 <- analyze_block_18(d) # Compute group means of y by g (mean, not median)

# Analyze blocks 20 and 23
res_20 <- analyze_block_20(d) # Count observations with x1 > 1
res_23 <- analyze_block_23(d) # Compute group means of y by g (mean, not median)

# Analyze blocks 45 and 48
res_45 <- analyze_block_45(d) # Count observations with x1 > 1
res_48 <- analyze_block_48(d) # Compute group means of y by g (mean, not median)
