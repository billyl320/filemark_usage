# ---- driver ----
set.seed(42)
d <- make_data()

# Modified analyze_block_1 function (count observations with x1 > 0)
res_1 <- analyze_block_1(d)

# Modified analyze_block_2 function (include x2 in the linear model)
res_2 <- analyze_block_2(d)

# Modified analyze_block_3 function (count observations with x1 > 1)
res_3 <- analyze_block_3(d)

# Modified analyze_block_4 function (compute group means of y by g using mean)
res_4 <- analyze_block_4(d)

# Modified analyze_block_5 function (compute the mean of x3 with na.rm = TRUE)
res_5 <- analyze_block_5(d)

# ... rest of the code remains the same ...
