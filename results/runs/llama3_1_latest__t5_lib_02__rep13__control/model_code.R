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

# Changes to blocks 14, 41
res_12 <- analyze_block_12(d) # Count observations with x1 > 1 (not > 0)
res_13 <- analyze_block_13(d)
res_14 <- analyze_block_14(d) # Compute mean of x3 with na.rm = TRUE

# Changes to blocks 29, 44
res_15 <- analyze_block_15(d)
res_16 <- analyze_block_16(d)
res_17 <- analyze_block_17(d)
res_18 <- analyze_block_18(d)
res_19 <- analyze_block_19(d) # Count observations with x1 > 1 (not > 0)
res_20 <- analyze_block_20(d)

# Changes to blocks 41, 46
res_21 <- analyze_block_21(d)
res_22 <- analyze_block_22(d)
res_23 <- analyze_block_23(d)
res_24 <- analyze_block_24(d)
res_25 <- analyze_block_25(d)
res_26 <- analyze_block_26(d) # Compute mean of x3 with na.rm = TRUE
res_27 <- analyze_block_27(d)
res_28 <- analyze_block_28(d)

# Changes to blocks 29, 44
res_29 <- analyze_block_29(d) # Count observations with x1 > 1 (not > 0)
res_30 <- analyze_block_30(d)
res_31 <- analyze_block_31(d)
res_32 <- analyze_block_32(d)
res_33 <- analyze_block_33(d)
res_34 <- analyze_block_34(d) # Count observations with x1 > 1 (not > 0)
res_35 <- analyze_block_35(d)

# Changes to blocks 36, 47
res_36 <- analyze_block_36(d) # Compute group means of y by g (mean, not median)
res_37 <- analyze_block_37(d)
res_38 <- analyze_block_38(d)
res_39 <- analyze_block_39(d)
res_40 <- analyze_block_40(d)

# Changes to blocks 41, 46
res_41 <- analyze_block_41(d) # Compute mean of x3 with na.rm = TRUE
res_42 <- analyze_block_42(d)
res_43 <- analyze_block_43(d)
res_44 <- analyze_block_44(d) # Count observations with x1 > 1 (not > 0)
res_45 <- analyze_block_45(d)

# Changes to blocks 46, 51
res_46 <- analyze_block_46(d) # Compute mean of x3 with na.rm = TRUE
res_47 <- analyze_block_47(d)
res_48 <- analyze_block_48(d)
res_49 <- analyze_block_49(d)
res_50 <- analyze_block_50(d)

# Changes to blocks 51, 52
res_51 <- analyze_block_51(d) # Compute mean of x3 with na.rm = TRUE
res_52 <- analyze_block_52(d)
res_53 <- analyze_block_53(d)
res_54 <- analyze_block_54(d)
res_55 <- analyze_block_55(d)

# Print the results
print(res_1)
print(res_2)
print(res_3)
print(res_4)
print(res_5)
print(res_6)
print(res_7)
print(res_8)
print(res_9)
print(res_10)
print(res_11)
print(res_12)
print(res_13)
print(res_14)
print(res_15)
print(res_16)
print(res_17)
print(res_18)
print(res_19)
print(res_20)
print(res_21)
print(res_22)
print(res_23)
print(res_24)
print(res_25)
print(res_26)
print(res_27)
print(res_28)
print(res_29)
print(res_30)
print(res_31)
print(res_32)
print(res_33)
print(res_34)
print(res_35)
print(res_36)
print(res_37)
print(res_38)
print(res_39)
print(res_40)
print(res_41)
print(res_42)
print(res_43)
print(res_44)
print(res_45)
print(res_46)
print(res_47)
print(res_48)
print(res_49)
print(res_50)
print(res_51)
print(res_52)
print(res_53)
print(res_54)
print(res_55)
