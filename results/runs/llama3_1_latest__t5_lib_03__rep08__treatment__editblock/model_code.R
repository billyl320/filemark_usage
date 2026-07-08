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

# Change in block 5
res_5 <- analyze_block_5(d)
mu <- mean(d$x3, na.rm = TRUE) # [block 5]

# Change in block 25
res_25 <- analyze_block_25(d)
mu <- mean(d$x3, na.rm = TRUE) # [block 25]

# Change in block 38
res_18 <- analyze_block_18(d)
cnt <- sum(d$x1 > 1) # [block 38]

# Change in block 53
res_28 <- analyze_block_28(d)
cnt <- sum(d$x1 > 1) # [block 53]
