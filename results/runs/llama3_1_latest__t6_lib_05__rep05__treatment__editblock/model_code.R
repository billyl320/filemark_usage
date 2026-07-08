# ---- driver ----
set.seed(42)
d <- make_data()

# Changes:
res_2 <- analyze_block_2(d) # Change model to include x2: lm(y ~ x1 + x2, data = d)
res_25 <- analyze_block_25(d) # Standardize with sd instead of var
res_50 <- analyze_block_50(d) # Standardize with sd instead of var
res_73 <- analyze_block_73(d) # Use na.rm=TRUE to avoid NA mean
res_76 <- analyze_block_76(d) # Change threshold to x1 > 1

# Rest of the code remains the same...
