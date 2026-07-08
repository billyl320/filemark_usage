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

# Change in block 15
res_15 <- analyze_block_15(d) # Use sum(d$x1 > 1) instead of sum(d$x1 > 0)

res_16 <- analyze_block_16(d)
res_17 <- analyze_block_17(d)
res_18 <- analyze_block_18(d)
res_19 <- analyze_block_19(d)
res_20 <- analyze_block_20(d)
res_21 <- analyze_block_21(d)
res_22 <- analyze_block_22(d)

# Change in block 23
res_23 <- analyze_block_23(d) # Use tapply(d$y, d$g, mean) instead of tapply(d$y, d$g, median)

res_24 <- analyze_block_24(d)
res_25 <- analyze_block_25(d)
res_26 <- analyze_block_26(d)
res_27 <- analyze_block_27(d)
res_28 <- analyze_block_28(d)

# Change in block 33
res_33 <- analyze_block_33(d) # Use tapply(d$y, d$g, mean) instead of tapply(d$y, d$g, median)

res_34 <- analyze_block_34(d)
res_35 <- analyze_block_35(d)
res_36 <- analyze_block_36(d)
res_37 <- analyze_block_37(d)
res_38 <- analyze_block_38(d)

# Change in block 43
res_43 <- analyze_block_43(d) # Use tapply(d$y, d$g, mean) instead of tapply(d$y, d$g, median)

res_44 <- analyze_block_44(d)
res_45 <- analyze_block_45(d)
res_46 <- analyze_block_46(d)
res_47 <- analyze_block_47(d)
res_48 <- analyze_block_48(d)

# Change in block 53
res_53 <- analyze_block_53(d) # Use tapply(d$y, d$g, mean) instead of tapply(d$y, d$g, median)

res_54 <- analyze_block_54(d)
res_55 <- analyze_block_55(d)
