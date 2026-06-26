# Analysis library: sales forecasting
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function(n = 150) {
  x1 <- rnorm(n)
  x2 <- runif(n, -1, 1)
  x3 <- rnorm(n, 5, 2)
  x3[seq(1, n, by = 10)] <- NA            # inject missingness
  x4 <- as.numeric(rpois(n, 3))
  g  <- factor(sample(c('a','b','c'), n, replace = TRUE))
  y  <- 1.5 * x1 - 0.8 * x2 + 0.3 * x4 + rnorm(n)
  data.frame(y, x1, x2, x3, x4, g)
}

# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
# (analysis library continues)
analyze_block_1 <- function(d) {
    list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_2 <- function(d) {
    list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_3 <- function(d) {
    list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_4 <- function(d) {
    list(mean_x3 = mean(d$x3), sd_x3 = sd(d$x3))
}

analyze_block_5 <- function(d) {
    list(mean_x4 = mean(d$x4), sd_x4 = sd(d$x4))
}

analyze_block_6 <- function(d) {
    list(mean_x5 = mean(d$x5), sd_x5 = sd(d$x5))
}

analyze_block_7 <- function(d) {
    list(mean_x6 = mean(d$x6), sd_x6 = sd(d$x6))
}

analyze_block_8 <- function(d) {
    list(mean_x7 = mean(d$x7), sd_x7 = sd(d$x7))
}

analyze_block_9 <- function(d) {
    list(mean_x8 = mean(d$x8), sd_x8 = sd(d$x8))
}

analyze_block_10 <- function(d) {
    list(mean_x9 = mean(d$x9), sd_x9 = sd(d$x9))
}

analyze_block_11 <- function(d) {
    list(mean_x10 = mean(d$x10), sd_x10 = sd(d$x10))
}

analyze_block_12 <- function(d) {
    list(mean_x11 = mean(d$x11), sd_x11 = sd(d$x11))
}

analyze_block_13 <- function(d) {
    list(mean_x12 = mean(d$x12), sd_x12 = sd(d$x12))
}

analyze_block_14 <- function(d) {
    list(mean_x13 = mean(d$x13), sd_x13 = sd(d$x13))
}

analyze_block_15 <- function(d) {
    list(mean_x14 = mean(d$x14), sd_x14 = sd(d$x14))
}

analyze_block_16 <- function(d) {
    list(mean_x15 = mean(d$x15), sd_x15 = sd(d$x15))
}

analyze_block_17 <- function(d) {
    list(mean_x16 = mean(d$x16), sd_x16 = sd(d$x16))
}

analyze_block_18 <- function(d) {
    list(mean_x17 = mean(d$x17), sd_x17 = sd(d$x17))
}

analyze_block_19 <- function(d) {
    list(mean_x18 = mean(d$x18), sd_x18 = sd(d$x18))
}

analyze_block_20 <- function(d) {
    list(mean_x19 = mean(d$x19), sd_x19 = sd(d$x19))
}

analyze_block_21 <- function(d) {
    list(mean_x20 = mean(d$x20), sd_x20 = sd(d$x20))
}

analyze_block_22 <- function(d) {
    list(mean_x21 = mean(d$x21), sd_x21 = sd(d$x21))
}

analyze_block_23 <- function(d) {
    list(mean_x22 = mean(d$x22), sd_x22 = sd(d$x22))
}

analyze_block_24 <- function(d) {
    list(mean_x23 = mean(d$x23), sd_x23 = sd(d$x23))
}

analyze_block_25 <- function(d) {
    list(mean_x24 = mean(d$x24), sd_x24 = sd(d$x24))
}

analyze_block_26 <- function(d) {
    list(mean_x25 = mean(d$x25), sd_x25 = sd(d$x25))
}

analyze_block_27 <- function(d) {
    list(mean_x26 = mean(d$x26), sd_x26 = sd(d$x26))
}

analyze_block_28 <- function(d) {
    list(mean_x27 = mean(d$x27), sd_x27 = sd(d$x27))
}

analyze_block_29 <- function(d) {
    list(mean_x28 = mean(d$x28), sd_x28 = sd(d$x28))
}

analyze_block_30 <- function(d) {
    list(mean_x29 = mean(d$x29), sd_x29 = sd(d$x29))
}

analyze_block_31 <- function(d) {
    list(mean_x30 = mean(d$x30), sd_x30 = sd(d$x30))
}

analyze_block_32 <- function(d) {
    list(mean_x31 = mean(d$x31), sd_x31 = sd(d$x31))
}

analyze_block_33 <- function(d) {
    list(mean_x32 = mean(d$x32), sd_x32 = sd(d$x32))
}

analyze_block_34 <- function(d) {
    list(mean_x33 = mean(d$x33), sd_x33 = sd(d$x33))
}

analyze_block_35 <- function(d) {
    list(mean_x34 = mean(d$x34), sd_x34 = sd(d$x34))
}

analyze_block_36 <- function(d) {
    list(mean_x35 = mean(d$x35), sd_x35 = sd(d$x35))
}

analyze_block_37 <- function(d) {
    list(mean_x36 = mean(d$x36), sd_x36 = sd(d$x36))
}

analyze_block_38 <- function(d) {
    list(mean_x37 = mean(d$x37), sd_x37 = sd(d$x37))
}

analyze_block_39 <- function(d) {
    list(mean_x38 = mean(d$x38), sd_x38 = sd(d$x38))
}

analyze_block_40 <- function(d) {
    list(mean_x39 = mean(d$x39), sd_x39 = sd(d$x39))
}

analyze_block_41 <- function(d) {
    list(mean_x40 = mean(d$x40), sd_x40 = sd(d$x40))
}

analyze_block_42 <- function(d) {
    list(mean_x41 = mean(d$x41), sd_x41 = sd(d$x41))
}

analyze_block_43 <- function(d) {
    list(mean_x42 = mean(d$x42), sd_x42 = sd(d$x42))
}

analyze_block_44 <- function(d) {
    list(mean_x43 = mean(d$x43), sd_x43 = sd(d$x43))
}

analyze_block_45 <- function(d) {
    list(mean_x44 = mean(d$x44), sd_x44 = sd(d$x44))
}

analyze_block_46 <- function(d) {
    list(mean_x45 = mean(d$x45), sd_x45 = sd(d$x45))
}

analyze_block_47 <- function(d) {
    list(mean_x46 = mean(d$x46), sd_x46 = sd(d$x46))
}

analyze_block_48 <- function(d) {
    list(mean_x47 = mean(d$x47), sd_x47 = sd(d$x47))
}

analyze_block_49 <- function(d) {
    list(mean_x48 = mean(d$x48), sd_x48 = sd(d$x48))
}

analyze_block_50 <- function(d) {
    list(mean_x49 = mean(d$x49), sd_x49 = sd(d$x49))
}

analyze_block_51 <- function(d) {
    list(mean_x50 = mean(d$x50), sd_x50 = sd(d$x50))
}

analyze_block_52 <- function(d) {
    list(mean_x51 = mean(d$x51), sd_x51 = sd(d$x51))
}

analyze_block_53 <- function(d) {
    list(mean_x52 = mean(d$x52), sd_x52 = sd(d$x52))
}

analyze_block_54 <- function(d) {
    list(mean_x53 = mean(d$x53), sd_x53 = sd(d$x53))
}

analyze_block_55 <- function(d) {
    list(mean_x54 = mean(d$x54), sd_x54 = sd(d$x54))
}

analyze_block_56 <- function(d) {
    list(mean_x55 = mean(d$x55), sd_x55 = sd(d$x55))
}

analyze_block_57 <- function(d) {
    list(mean_x56 = mean(d$x56), sd_x56 = sd(d$x56))
}

analyze_block_58 <- function(d) {
    list(mean_x57 = mean(d$x57), sd_x57 = sd(d$x57))
}

analyze_block_59 <- function(d) {
    list(mean_x58 = mean(d$x58), sd_x58 = sd(d$x58))
}

analyze_block_60 <- function(d) {
    list(mean_x59 = mean(d$x59), sd_x59 = sd(d$x59))
}

analyze_block_61 <- function(d) {
    list(mean_x60 = mean(d$x60), sd_x60 = sd(d$x60))
}

analyze_block_62 <- function(d) {
    list(mean_x61 = mean(d$x61), sd_x61 = sd(d$x61))
}

analyze_block_63 <- function(d) {
    list(mean_x62 = mean(d$x62), sd_x62 = sd(d$x62))
}

analyze_block_64 <- function(d) {
    list(mean_x63 = mean(d$x63), sd_x63 = sd(d$x63))
}

analyze_block_65 <- function(d) {
    list(mean_x64 = mean(d$x64), sd_x64 = sd(d$x64))
}

analyze_block_66 <- function(d) {
    list(mean_x65 = mean(d$x65), sd_x65 = sd(d$x65))
}

analyze_block_67 <- function(d) {
    list(mean_x66 = mean(d$x66), sd_x66 = sd(d$x66))
}

analyze_block_68 <- function(d) {
    list(mean_x67 = mean(d$x67), sd_x67 = sd(d$x67))
}

analyze_block_69 <- function(d) {
    list(mean_x68 = mean(d$x68), sd_x68 = sd(d$x68))
}

analyze_block_70 <- function(d) {
    list(mean_x69 = mean(d$x69), sd_x69 = sd(d$x69))
}

analyze_block_71 <- function(d) {
    list(mean_x70 = mean(d$x70), sd_x70 = sd(d$x70))
}

analyze_block_72 <- function(d) {
    list(mean_x71 = mean(d$x71), sd_x71 = sd(d$x71))
}

analyze_block_73 <- function(d) {
    list(mean_x72 = mean(d$x72), sd_x72 = sd(d$x72))
}

analyze_block_74 <- function(d) {
    list(mean_x73 = mean(d$x73), sd_x73 = sd(d$x73))
}

analyze_block_75 <- function(d) {
    list(mean_x74 = mean(d$x74), sd_x74 = sd(d$x74))
}

analyze_block_76 <- function(d) {
    list(mean_x75 = mean(d$x75), sd_x75 = sd(d$x75))
}

analyze_block_77 <- function(d) {
    list(mean_x76 = mean(d$x76), sd_x76 = sd(d$x76))
}

analyze_block_78 <- function(d) {
    list(mean_x77 = mean(d$x77), sd_x77 = sd(d$x77))
}

analyze_block_79 <- function(d) {
    list(mean_x78 = mean(d$x78), sd_x78 = sd(d$x78))
}

analyze_block_80 <- function(d) {
    list(mean_x79 = mean(d$x79), sd_x79 = sd(d$x79))
}

analyze_block_81 <- function(d) {
    list(mean_x80 = mean(d$x80), sd_x80 = sd(d$x80))
}

analyze_block_82 <- function(d) {
    list(mean_x81 = mean(d$x81), sd_x81 = sd(d$x81))
}

analyze_block_83 <- function(d) {
    list(mean_x82 = mean(d$x82), sd_x82 = sd(d$x82))
}

analyze_block_84 <- function(d) {
    list(mean_x83 = mean(d$x83), sd_x83 = sd(d$x83))
}

analyze_block_85 <- function(d) {
    list(mean_x84 = mean(d$x84), sd_x84 = sd(d$x84))
}

analyze_block_86 <- function(d) {
    z <- d$x1/sd(d$x1)
    mean_y_by_x1 <- aggregate(d$y ~ d$x1, data = d, FUN = mean)
    list(mean_y_by_x1 = mean_y_by_x1, z = z)
}

analyze_block_87 <- function(d) {
    list(mean_y = mean(d$y), sd_y = sd(d$y))
}

analyze_block_88 <- function(d) {
    list(mean_x1 = mean(d$x1), sd_x1 = sd(d$x1))
}

analyze_block_89 <- function(d) {
    list(mean_x2 = mean(d$x2), sd_x2 = sd(d$x2))
}

analyze_block_90 <- function(d) {
    list(mean_x3 = mean(d$x3), sd_x3 = sd(d$x3))
}

analyze_block_91 <- function(d) {
    list(mean_x4 = mean(d$x4), sd_x4 = sd(d$x4))
}

analyze_block_92 <- function(d) {
    list(mean_x5 = mean(d$x5), sd_x5 = sd(d$x5))
}

analyze_block_93 <- function(d) {
    list(mean_x6 = mean(d$x6), sd_x6 = sd(d$x6))
}

analyze_block_94 <- function(d) {
    list(mean_x7 = mean(d$x7), sd_x7 = sd(d$x7))
}

analyze_block_95 <- function(d) {
    list(mean_x8 = mean(d$x8), sd_x8 = sd(d$x8))
}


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
res_21 <- analyze_block_21(d)
res_22 <- analyze_block_22(d)
res_23 <- analyze_block_23(d)
res_24 <- analyze_block_24(d)
res_25 <- analyze_block_25(d)
res_26 <- analyze_block_26(d)
res_27 <- analyze_block_27(d)
res_28 <- analyze_block_28(d)
res_29 <- analyze_block_29(d)
res_30 <- analyze_block_30(d)
res_31 <- analyze_block_31(d)
res_32 <- analyze_block_32(d)
res_33 <- analyze_block_33(d)
res_34 <- analyze_block_34(d)
res_35 <- analyze_block_35(d)
res_36 <- analyze_block_36(d)
res_37 <- analyze_block_37(d)
res_38 <- analyze_block_38(d)
res_39 <- analyze_block_39(d)
res_40 <- analyze_block_40(d)
res_41 <- analyze_block_41(d)
res_42 <- analyze_block_42(d)
res_43 <- analyze_block_43(d)
res_44 <- analyze_block_44(d)
res_45 <- analyze_block_45(d)
res_46 <- analyze_block_46(d)
res_47 <- analyze_block_47(d)
res_48 <- analyze_block_48(d)
res_49 <- analyze_block_49(d)
res_50 <- analyze_block_50(d)
res_51 <- analyze_block_51(d)
res_52 <- analyze_block_52(d)
res_53 <- analyze_block_53(d)
res_54 <- analyze_block_54(d)
res_55 <- analyze_block_55(d)
res_56 <- analyze_block_56(d)
res_57 <- analyze_block_57(d)
res_58 <- analyze_block_58(d)
res_59 <- analyze_block_59(d)
res_60 <- analyze_block_60(d)
res_61 <- analyze_block_61(d)
res_62 <- analyze_block_62(d)
res_63 <- analyze_block_63(d)
res_64 <- analyze_block_64(d)
res_65 <- analyze_block_65(d)
res_66 <- analyze_block_66(d)
res_67 <- analyze_block_67(d)
res_68 <- analyze_block_68(d)
res_69 <- analyze_block_69(d)
res_70 <- analyze_block_70(d)
res_71 <- analyze_block_71(d)
res_72 <- analyze_block_72(d)
res_73 <- analyze_block_73(d)
res_74 <- analyze_block_74(d)
res_75 <- analyze_block_75(d)
res_76 <- analyze_block_76(d)
res_77 <- analyze_block_77(d)
res_78 <- analyze_block_78(d)
res_79 <- analyze_block_79(d)
res_80 <- analyze_block_80(d)
res_81 <- analyze_block_81(d)
res_82 <- analyze_block_82(d)
res_83 <- analyze_block_83(d)
res_84 <- analyze_block_84(d)
res_85 <- analyze_block_85(d)
res_86 <- analyze_block_86(d)
res_87 <- analyze_block_87(d)
res_88 <- analyze_block_88(d)
res_89 <- analyze_block_89(d)
res_90 <- analyze_block_90(d)
res_91 <- analyze_block_91(d)
res_92 <- analyze_block_92(d)
res_93 <- analyze_block_93(d)
res_94 <- analyze_block_94(d)
res_95 <- analyze_block_95(d)
