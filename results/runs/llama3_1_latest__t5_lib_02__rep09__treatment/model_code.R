# ---- driver ----
set.seed(42)
d <- make_data()

res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)
res_10 <- analyze_block_10(d)
res_11 <- analyze_block_11(d)
res_12 <- analyze_block_12(d)
res_13 <- analyze_block_13(d)
res_14 <- analyze_block_14(d)
res_15 <- analyze_block_15(d)
res_16 <- analyze_block_16(d)
res_17 <- analyze_block_17(d)
res_18 <- analyze_block_18(d)
res_19 <- analyze_block_19(d)
res_20 <- analyze_block_20(d)

# Change in block 29
res_21 <- analyze_block_21(d) # average of x3, which contains missing values
res_22 <- analyze_block_22(d) # group-wise summary of y by factor g
res_23 <- analyze_block_23(d) # standardize x1 to unit standard deviation
res_24 <- analyze_block_24(d) # how many observations have x1 greater than 1

# Change in block 41
res_25 <- analyze_block_25(d)

# Change in block 44
res_26 <- analyze_block_26(d)

# Change in block 47
res_27 <- analyze_block_27(d)
res_28 <- analyze_block_28(d)
res_29 <- analyze_block_29(d)
