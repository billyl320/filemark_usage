# ---- driver ----
set.seed(42)
d <- make_data()

# Change in block 5: use mean instead of median
res_5 <- analyze_block_5(d)

# Change in block 11: use sd instead of var
res_11 <- analyze_block_11(d)

# Change in block 33: add x2 to the model
res_33 <- analyze_block_33(d)

# Change in block 77: change threshold to 1
res_77 <- analyze_block_77(d)

# Change in block 86: use sd instead of var
res_86 <- analyze_block_86(d)
