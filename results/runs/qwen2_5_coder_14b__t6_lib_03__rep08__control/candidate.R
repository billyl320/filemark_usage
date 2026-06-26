# Analysis library: marketing funnel
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function() {
    n <- 100
    g <- sample(letters[1:4], size = n, replace = TRUE)
    x1 <- rnorm(n, mean = 50, sd = 10)
    x2 <- rnorm(n, mean = 30, sd = 5)
    e <- rnorm(n, mean = 0, sd = 5)
    y <- 2 + 0.5 * x1 + 0.3 * x2 + e
    data.frame(g = g, x1 = x1, x2 = x2, y = y)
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
    mu_x1 <- mean(d$x1)
    sd_x1 <- sd(d$x1)
    list(mu_x1 = mu_x1, sd_x1 = sd_x1)
}

analyze_block_2 <- function(d) {
    range_y <- range(d$y)
    list(range_y = range_y)
}

analyze_block_3 <- function(d) {
    mu_g <- tapply(d$y, d$g, mean)
    list(mu_g = mu_g)
}

analyze_block_4 <- function(d) {
    sd_g <- tapply(d$y, d$g, sd)
    list(sd_g = sd_g)
}

analyze_block_5 <- function(d) {
    cor_xy <- cor(d$x1, d$y)
    list(cor_xy = cor_xy)
}

analyze_block_6 <- function(d) {
    summary_y <- summary(d$y)
    list(summary_y = summary_y)
}

analyze_block_7 <- function(d) {
    mu_x2 <- mean(d$x2)
    sd_x2 <- sd(d$x2)
    list(mu_x2 = mu_x2, sd_x2 = sd_x2)
}

analyze_block_8 <- function(d) {
    range_x1 <- range(d$x1)
    list(range_x1 = range_x1)
}

analyze_block_9 <- function(d) {
    mu_gx1 <- tapply(d$x1, d$g, mean)
    list(mu_gx1 = mu_gx1)
}

analyze_block_10 <- function(d) {
    sd_gx1 <- tapply(d$x1, d$g, sd)
    list(sd_gx1 = sd_gx1)
}

analyze_block_11 <- function(d) {
    cor_x1y <- cor(d$x1, d$y)
    list(cor_x1y = cor_x1y)
}

analyze_block_12 <- function(d) {
    summary_x1 <- summary(d$x1)
    list(summary_x1 = summary_x1)
}

analyze_block_13 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_14 <- function(d) {
    range_x2 <- range(d$x2)
    list(range_x2 = range_x2)
}

analyze_block_15 <- function(d) {
    mu_gx2 <- tapply(d$x2, d$g, mean)
    list(mu_gx2 = mu_gx2)
}

analyze_block_16 <- function(d) {
    sd_gx2 <- tapply(d$x2, d$g, sd)
    list(sd_gx2 = sd_gx2)
}

analyze_block_17 <- function(d) {
    cor_x2y <- cor(d$x2, d$y)
    list(cor_x2y = cor_x2y)
}

analyze_block_18 <- function(d) {
    summary_x2 <- summary(d$x2)
    list(summary_x2 = summary_x2)
}

analyze_block_19 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_20 <- function(d) {
    range_y <- range(d$y)
    list(range_y = range_y)
}

analyze_block_21 <- function(d) {
    mu_gy <- tapply(d$y, d$g, mean)
    list(mu_gy = mu_gy)
}

analyze_block_22 <- function(d) {
    sd_gy <- tapply(d$y, d$g, sd)
    list(sd_gy = sd_gy)
}

analyze_block_23 <- function(d) {
    cor_xy <- cor(d$x1, d$y)
    list(cor_xy = cor_xy)
}

analyze_block_24 <- function(d) {
    summary_y <- summary(d$y)
    list(summary_y = summary_y)
}

analyze_block_25 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_26 <- function(d) {
    range_x1 <- range(d$x1)
    list(range_x1 = range_x1)
}

analyze_block_27 <- function(d) {
    mu_gx1 <- tapply(d$x1, d$g, mean)
    list(mu_gx1 = mu_gx1)
}

analyze_block_28 <- function(d) {
    sd_gx1 <- tapply(d$x1, d$g, sd)
    list(sd_gx1 = sd_gx1)
}

analyze_block_29 <- function(d) {
    cor_x1y <- cor(d$x1, d$y)
    list(cor_x1y = cor_x1y)
}

analyze_block_30 <- function(d) {
    summary_x1 <- summary(d$x1)
    list(summary_x1 = summary_x1)
}

analyze_block_31 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_32 <- function(d) {
    range_x2 <- range(d$x2)
    list(range_x2 = range_x2)
}

analyze_block_33 <- function(d) {
    mu_gx2 <- tapply(d$x2, d$g, mean)
    list(mu_gx2 = mu_gx2)
}

analyze_block_34 <- function(d) {
    sd_gx2 <- tapply(d$x2, d$g, sd)
    list(sd_gx2 = sd_gx2)
}

analyze_block_35 <- function(d) {
    cor_x2y <- cor(d$x2, d$y)
    list(cor_x2y = cor_x2y)
}

analyze_block_36 <- function(d) {
    summary_x2 <- summary(d$x2)
    list(summary_x2 = summary_x2)
}

analyze_block_37 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_38 <- function(d) {
    range_y <- range(d$y)
    list(range_y = range_y)
}

analyze_block_39 <- function(d) {
    mu_gy <- tapply(d$y, d$g, mean)
    list(mu_gy = mu_gy)
}

analyze_block_40 <- function(d) {
    sd_gy <- tapply(d$y, d$g, sd)
    list(sd_gy = sd_gy)
}

analyze_block_41 <- function(d) {
    cor_xy <- cor(d$x1, d$y)
    list(cor_xy = cor_xy)
}

analyze_block_42 <- function(d) {
    summary_y <- summary(d$y)
    list(summary_y = summary_y)
}

analyze_block_43 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_44 <- function(d) {
    range_x1 <- range(d$x1)
    list(range_x1 = range_x1)
}

analyze_block_45 <- function(d) {
    mu_gx1 <- tapply(d$x1, d$g, mean)
    list(mu_gx1 = mu_gx1)
}

analyze_block_46 <- function(d) {
    sd_gx1 <- tapply(d$x1, d$g, sd)
    list(sd_gx1 = sd_gx1)
}

analyze_block_47 <- function(d) {
    cor_x1y <- cor(d$x1, d$y)
    list(cor_x1y = cor_x1y)
}

analyze_block_48 <- function(d) {
    summary_x1 <- summary(d$x1)
    list(summary_x1 = summary_x1)
}

analyze_block_49 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_50 <- function(d) {
    range_x2 <- range(d$x2)
    list(range_x2 = range_x2)
}

analyze_block_51 <- function(d) {
    mu_gx2 <- tapply(d$x2, d$g, mean)
    list(mu_gx2 = mu_gx2)
}

analyze_block_52 <- function(d) {
    sd_gx2 <- tapply(d$x2, d$g, sd)
    list(sd_gx2 = sd_gx2)
}

analyze_block_53 <- function(d) {
    cor_x2y <- cor(d$x2, d$y)
    list(cor_x2y = cor_x2y)
}

analyze_block_54 <- function(d) {
    summary_x2 <- summary(d$x2)
    list(summary_x2 = summary_x2)
}

analyze_block_55 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_56 <- function(d) {
    range_y <- range(d$y)
    list(range_y = range_y)
}

analyze_block_57 <- function(d) {
    mu_gy <- tapply(d$y, d$g, mean)
    list(mu_gy = mu_gy)
}

analyze_block_58 <- function(d) {
    sd_gy <- tapply(d$y, d$g, sd)
    list(sd_gy = sd_gy)
}

analyze_block_59 <- function(d) {
    cor_xy <- cor(d$x1, d$y)
    list(cor_xy = cor_xy)
}

analyze_block_60 <- function(d) {
    summary_y <- summary(d$y)
    list(summary_y = summary_y)
}

analyze_block_61 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_62 <- function(d) {
    range_x1 <- range(d$x1)
    list(range_x1 = range_x1)
}

analyze_block_63 <- function(d) {
    mu_gx1 <- tapply(d$x1, d$g, mean)
    list(mu_gx1 = mu_gx1)
}

analyze_block_64 <- function(d) {
    sd_gx1 <- tapply(d$x1, d$g, sd)
    list(sd_gx1 = sd_gx1)
}

analyze_block_65 <- function(d) {
    cor_x1y <- cor(d$x1, d$y)
    list(cor_x1y = cor_x1y)
}

analyze_block_66 <- function(d) {
    summary_x1 <- summary(d$x1)
    list(summary_x1 = summary_x1)
}

analyze_block_67 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_68 <- function(d) {
    range_x2 <- range(d$x2)
    list(range_x2 = range_x2)
}

analyze_block_69 <- function(d) {
    mu_gx2 <- tapply(d$x2, d$g, mean)
    list(mu_gx2 = mu_gx2)
}

analyze_block_70 <- function(d) {
    sd_gx2 <- tapply(d$x2, d$g, sd)
    list(sd_gx2 = sd_gx2)
}

analyze_block_71 <- function(d) {
    cor_x2y <- cor(d$x2, d$y)
    list(cor_x2y = cor_x2y)
}

analyze_block_72 <- function(d) {
    summary_x2 <- summary(d$x2)
    list(summary_x2 = summary_x2)
}

analyze_block_73 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_74 <- function(d) {
    range_y <- range(d$y)
    list(range_y = range_y)
}

analyze_block_75 <- function(d) {
    mu_gy <- tapply(d$y, d$g, mean)
    list(mu_gy = mu_gy)
}

analyze_block_76 <- function(d) {
    sd_gy <- tapply(d$y, d$g, sd)
    list(sd_gy = sd_gy)
}

analyze_block_77 <- function(d) {
    cor_xy <- cor(d$x1, d$y)
    list(cor_xy = cor_xy)
}

analyze_block_78 <- function(d) {
    summary_y <- summary(d$y)
    list(summary_y = summary_y)
}

analyze_block_79 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_80 <- function(d) {
    range_x1 <- range(d$x1)
    list(range_x1 = range_x1)
}

analyze_block_81 <- function(d) {
    mu_gx1 <- tapply(d$x1, d$g, mean)
    list(mu_gx1 = mu_gx1)
}

analyze_block_82 <- function(d) {
    sd_gx1 <- tapply(d$x1, d$g, sd)
    list(sd_gx1 = sd_gx1)
}

analyze_block_83 <- function(d) {
    cor_x1y <- cor(d$x1, d$y)
    list(cor_x1y = cor_x1y)
}

analyze_block_84 <- function(d) {
    summary_x1 <- summary(d$x1)
    list(summary_x1 = summary_x1)
}

analyze_block_85 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_86 <- function(d) {
    range_x2 <- range(d$x2)
    list(range_x2 = range_x2)
}

analyze_block_87 <- function(d) {
    mu_gx2 <- tapply(d$x2, d$g, mean)
    list(mu_gx2 = mu_gx2)
}

analyze_block_88 <- function(d) {
    sd_gx2 <- tapply(d$x2, d$g, sd)
    list(sd_gx2 = sd_gx2)
}

analyze_block_89 <- function(d) {
    cor_x2y <- cor(d$x2, d$y)
    list(cor_x2y = cor_x2y)
}

analyze_block_90 <- function(d) {
    summary_x2 <- summary(d$x2)
    list(summary_x2 = summary_x2)
}

analyze_block_91 <- function(d) {
    mu_x3 <- mean(d$x3, na.rm = TRUE)
    sd_x3 <- sd(d$x3, na.rm = TRUE)
    list(mu_x3 = mu_x3, sd_x3 = sd_x3)
}

analyze_block_92 <- function(d) {
    range_y <- range(d$y)
    list(range_y = range_y)
}

analyze_block_93 <- function(d) {
    mu_gy <- tapply(d$y, d$g, mean)
    list(mu_gy = mu_gy)
}

analyze_block_94 <- function(d) {
    sd_gy <- tapply(d$y, d$g, sd)
    list(sd_gy = sd_gy)
}

analyze_block_95 <- function(d) {
    cor_xy <- cor(d$x1, d$y)
    list(cor_xy = cor_xy)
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
