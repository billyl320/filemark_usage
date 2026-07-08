# ---- driver ----
set.seed(42)
d <- make_data()

res_1 <- analyze_block_1(d)

res_2 <- analyze_block_2(d)

res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)

# Change 1: Include x2 in the linear model
res_6 <- analyze_block_6(d) # y ~ x1 + x2

res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)

# Change 2: Count observations with x1 > 1 (not > 0)
res_10 <- analyze_block_10(d)
res_11 <- analyze_block_11(d)

res_12 <- analyze_block_12(d)
res_13 <- analyze_block_13(d) # Compute group means of y by g (mean, not median)
res_14 <- analyze_block_14(d)

# Change 3: Compute the mean of x3 with na.rm = TRUE so it is not NA
res_15 <- analyze_block_15(d)
res_16 <- analyze_block_16(d) # y ~ x1 + x2

res_17 <- analyze_block_17(d)
res_18 <- analyze_block_18(d)

# Change 4: Compute the mean of x3 with na.rm = TRUE so it is not NA
res_19 <- analyze_block_19(d)
res_20 <- analyze_block_20(d) # Count observations with x1 > 1 (not > 0)

res_21 <- analyze_block_21(d) # y ~ x1 + x2

# ... rest of the code remains the same ...
