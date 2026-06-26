# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze blocks 15 and 43
res_15 <- analyze_block_15(d) # Count observations with x1 > 1
res_43 <- analyze_block_43(d) # Compute group means of y by g (mean, not median)

# Analyze blocks 20 and 40
res_20 <- analyze_block_20(d) # Count observations with x1 > 1
res_40 <- analyze_block_40(d) # Count observations with x1 > 1

# Analyze block 16
res_16 <- analyze_block_16(d)

# Print results
print(res_15)
print(res_43)
print(res_20)
print(res_40)
print(res_16)
