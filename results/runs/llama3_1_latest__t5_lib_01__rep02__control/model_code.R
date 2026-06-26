# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze block 15: Count observations with x1 > 1
res_15 <- analyze_block_15(d)

# Analyze block 16: Compute group means of y by g (mean, not median)
res_13 <- analyze_block_13(d) # changed from res_16 to res_13

# Analyze block 20: Count observations with x1 > 1
res_20 <- analyze_block_15(d)

# Analyze block 26: Compute group means of y by g (mean, not median)
res_14 <- analyze_block_14(d) # changed from res_16 to res_14

# ... and so on for the rest of the blocks ...
