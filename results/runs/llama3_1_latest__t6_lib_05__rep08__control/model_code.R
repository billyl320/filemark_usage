# ---- driver ----
set.seed(42)
d <- make_data()
res_57 <- analyze_block_57(d) # Changed to include x2 in linear model and standardize x1 by dividing by sd(x1)
res_58 <- analyze_block_58(d) # Compute the mean of x3 with na.rm = TRUE
res_59 <- analyze_block_59(d) # Count observations with x1 > 1 (not > 0)
