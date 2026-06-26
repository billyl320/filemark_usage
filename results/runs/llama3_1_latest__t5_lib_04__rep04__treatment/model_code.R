# ---- driver ----
set.seed(42)
d <- make_data()

# Corrected blocks
res_11 <- analyze_block_11(d) # [block 11]
res_13 <- analyze_block_13(d) # [block 13]
res_22 <- analyze_block_22(d) # [block 22]
res_33 <- analyze_block_33(d) # [block 33]

# Rest of the code remains the same
