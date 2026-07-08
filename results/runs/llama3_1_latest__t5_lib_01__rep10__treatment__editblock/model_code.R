# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze blocks 1-55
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

# Fix threshold in block 15
res_15 <- analyze_block_15(d$x1 > 1) # [block 15]

res_16 <- analyze_block_16(d)
res_17 <- analyze_block_17(d)
res_18 <- analyze_block_18(d)
res_19 <- analyze_block_19(d)
res_20 <- analyze_block_20(d)

# Fix threshold in block 21
res_21 <- analyze_block_21(d$x1 > 1) # [block 21]

res_22 <- analyze_block_22(d)
res_23 <- analyze_block_23(d$d$y, d$d$g, mean) # [block 23]
res_24 <- analyze_block_24(d)
res_25 <- analyze_block_25(d$x1 > 1) # [block 25]

# Fix threshold in block 31
res_31 <- analyze_block_31(d$x1 > 1) # [block 31]

res_32 <- analyze_block_32(d)
res_33 <- analyze_block_33(d$d$y, d$d$g, mean) # [block 33]
res_34 <- analyze_block_34(d)
res_35 <- analyze_block_35(d$x1 > 1) # [block 35]

# Fix threshold in block 41
res_41 <- analyze_block_41(d$x1 > 1) # [block 41]

res_42 <- analyze_block_42(d)
res_43 <- analyze_block_43(d$d$y, d$d$g, mean) # [block 43]
res_44 <- analyze_block_44(d)
res_45 <- analyze_block_45(d$x1 > 1) # [block 45]

# Fix threshold in block 51
res_51 <- analyze_block_51(d$x1 > 1) # [block 51]

res_52 <- analyze_block_52(d)
res_53 <- analyze_block_53(d$d$y, d$d$g, mean) # [block 53]
res_54 <- analyze_block_54(d)
res_55 <- analyze_block_55(d$x1 > 1) # [block 55]

# ... rest of the code remains the same ...
