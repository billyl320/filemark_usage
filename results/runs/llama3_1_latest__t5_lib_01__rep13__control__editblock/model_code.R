# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze blocks 15 and 20
res_15_new <- analyze_block_15(d) # Count observations with x1 > 1
res_20_new <- analyze_block_20(d) # Compute group means of y by g (mean, not median)

# Analyze blocks 25 and 30
res_25_new <- analyze_block_25(d) # Count observations with x1 > 1
res_30_new <- analyze_block_30(d) # Compute group means of y by g (mean, not median)

# Save results to a list
results <- list(
  res_15 = res_15_new,
  res_20 = res_20_new,
  res_25 = res_25_new,
  res_30 = res_30_new
)
