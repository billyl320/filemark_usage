# ---- driver ----
set.seed(42)
d <- make_data()

# Analyze blocks 15-20 and 25-30
res_15 <- analyze_block_15(d) # Count observations with x1 > 1 (not > 0)
res_16 <- analyze_block_16(d)
res_17 <- analyze_block_17(d)
res_18 <- analyze_block_18(d)
res_19 <- analyze_block_19(d)
res_20 <- analyze_block_20(d)

# Analyze blocks 25-30
res_25 <- analyze_block_25(d) # Count observations with x1 > 1 (not > 0)
res_26 <- analyze_block_26(d)
res_27 <- analyze_block_27(d)
res_28 <- analyze_block_28(d)
res_29 <- analyze_block_29(d)
res_30 <- analyze_block_30(d)

# Analyze blocks 41-46
res_41 <- analyze_block_41(d) # Count observations with x1 > 1 (not > 0)
res_42 <- analyze_block_42(d)
res_43 <- analyze_block_43(d)
res_44 <- analyze_block_44(d)
res_45 <- analyze_block_45(d)
res_46 <- analyze_block_46(d)

# Analyze blocks 51-55
res_51 <- analyze_block_51(d) # Count observations with x1 > 1 (not > 0)
res_52 <- analyze_block_52(d)
res_53 <- analyze_block_53(d)
res_54 <- analyze_block_54(d)
res_55 <- analyze_block_55(d)
