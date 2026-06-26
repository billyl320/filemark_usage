# Analysis library: genomics QC
# Base R only. make_data() builds the dataset; analyze_block_* compute results;
# the driver at the bottom runs every block and stores its result in res_<i>.

make_data <- function() {
    n <- sample(100:200, size = 1)
    x1 <- rnorm(n, mean = 5, sd = 2)
    x2 <- runif(n, min = 0, max = 10)
    x3 <- rexp(n, rate = 0.1)
    g <- sample(c("A", "B"), size = n, replace = TRUE)
    y <- 2 + 0.5 * x1 - 0.3 * x2 + rnorm(n, sd = 1)
    data.frame(x1 = x1, x2 = x2, x3 = x3, g = g, y = y)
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
    summary(d$x1)
}

analyze_block_2 <- function(d) {
    hist(d$x1)
}

analyze_block_3 <- function(d) {
    boxplot(d$x1 ~ d$g)
}

analyze_block_4 <- function(d) {
    cor(d$x1, d$x2)
}

analyze_block_5 <- function(d) {
    lm(y ~ x1 + x2, data = d)$coefficients
}

analyze_block_6 <- function(d) {
    table(d$g)
}

analyze_block_7 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_8 <- function(d) {
    sd(d$x3, na.rm = TRUE)
}

analyze_block_9 <- function(d) {
    quantile(d$x3, probs = c(0.25, 0.75), na.rm = TRUE)
}

analyze_block_10 <- function(d) {
    var(d$x3, na.rm = TRUE)
}

analyze_block_11 <- function(d) {
    summary(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_12 <- function(d) {
    anova(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_13 <- function(d) {
    t.test(y ~ g, data = d)
}

analyze_block_14 <- function(d) {
    pairwise.t.test(y ~ g, data = d)
}

analyze_block_15 <- function(d) {
    summary(aov(y ~ x1 * x2, data = d))
}

analyze_block_16 <- function(d) {
    lm(y ~ poly(x1, 2), data = d)$coefficients
}

analyze_block_17 <- function(d) {
    summary(lm(y ~ log(x1 + 1), data = d))
}

analyze_block_18 <- function(d) {
    summary(lm(y ~ I(x1^2), data = d))
}

analyze_block_19 <- function(d) {
    summary(lm(y ~ sqrt(x1), data = d))
}

analyze_block_20 <- function(d) {
    sum(d$x1 > 1)
}

analyze_block_21 <- function(d) {
    mean(d$y, na.rm = TRUE)
}

analyze_block_22 <- function(d) {
    sd(d$y, na.rm = TRUE)
}

analyze_block_23 <- function(d) {
    min(d$y, na.rm = TRUE)
}

analyze_block_24 <- function(d) {
    max(d$y, na.rm = TRUE)
}

analyze_block_25 <- function(d) {
    quantile(d$y, probs = c(0.25, 0.75), na.rm = TRUE)
}

analyze_block_26 <- function(d) {
    var(d$y, na.rm = TRUE)
}

analyze_block_27 <- function(d) {
    summary(lm(y ~ x1 + I(x1^2), data = d))
}

analyze_block_28 <- function(d) {
    summary(lm(y ~ x1 + I(log(x1 + 1)), data = d))
}

analyze_block_29 <- function(d) {
    summary(lm(y ~ x1 + I(sqrt(x1)), data = d))
}

analyze_block_30 <- function(d) {
    summary(lm(y ~ x1 + g, data = d))
}

analyze_block_31 <- function(d) {
    summary(lm(y ~ x2 + g, data = d))
}

analyze_block_32 <- function(d) {
    summary(lm(y ~ x1 + x2 + g, data = d))
}

analyze_block_33 <- function(d) {
    summary(lm(y ~ poly(x1, 2) + g, data = d))
}

analyze_block_34 <- function(d) {
    summary(lm(y ~ log(x1 + 1) + g, data = d))
}

analyze_block_35 <- function(d) {
    summary(lm(y ~ I(x1^2) + g, data = d))
}

analyze_block_36 <- function(d) {
    summary(lm(y ~ sqrt(x1) + g, data = d))
}

analyze_block_37 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_38 <- function(d) {
    sd(d$x3, na.rm = TRUE)
}

analyze_block_39 <- function(d) {
    min(d$x3, na.rm = TRUE)
}

analyze_block_40 <- function(d) {
    max(d$x3, na.rm = TRUE)
}

analyze_block_41 <- function(d) {
    quantile(d$x3, probs = c(0.25, 0.75), na.rm = TRUE)
}

analyze_block_42 <- function(d) {
    var(d$x3, na.rm = TRUE)
}

analyze_block_43 <- function(d) {
    summary(lm(y ~ x1 + I(x1^2) + g, data = d))
}

analyze_block_44 <- function(d) {
    summary(lm(y ~ x1 + I(log(x1 + 1)) + g, data = d))
}

analyze_block_45 <- function(d) {
    summary(lm(y ~ x1 + I(sqrt(x1)) + g, data = d))
}

analyze_block_46 <- function(d) {
    summary(lm(y ~ poly(x1, 2) + I(log(x1 + 1)), data = d))
}

analyze_block_47 <- function(d) {
    summary(lm(y ~ poly(x1, 2) + I(sqrt(x1)), data = d))
}

analyze_block_48 <- function(d) {
    summary(lm(y ~ log(x1 + 1) + I(sqrt(x1)), data = d))
}

analyze_block_49 <- function(d) {
    summary(lm(y ~ x1 + I(log(x1 + 1)) + I(sqrt(x1)), data = d))
}

analyze_block_50 <- function(d) {
    summary(lm(y ~ poly(x1, 2) + x2, data = d))
}

analyze_block_51 <- function(d) {
    summary(lm(y ~ log(x1 + 1) + x2, data = d))
}

analyze_block_52 <- function(d) {
    summary(lm(y ~ I(sqrt(x1)) + x2, data = d))
}

analyze_block_53 <- function(d) {
    summary(lm(y ~ poly(x1, 2) + log(x1 + 1), data = d))
}

analyze_block_54 <- function(d) {
    summary(lm(y ~ poly(x1, 2) + I(sqrt(x1)), data = d))
}

analyze_block_55 <- function(d) {
    summary(lm(y ~ log(x1 + 1) + I(sqrt(x1)), data = d))
}

analyze_block_56 <- function(d) {
    summary(lm(y ~ poly(x1, 2) + x2 + g, data = d))
}

analyze_block_57 <- function(d) {
    summary(lm(y ~ log(x1 + 1) + x2 + g, data = d))
}

analyze_block_58 <- function(d) {
    summary(lm(y ~ I(sqrt(x1)) + x2 + g, data = d))
}

analyze_block_59 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(mean = mean(z), sd = sd(z))
}

analyze_block_60 <- function(d) {
    summary(lm(y ~ x1 + I(x1^2) + x2, data = d))
}

analyze_block_61 <- function(d) {
    summary(lm(y ~ x1 + I(log(x1 + 1)) + x2, data = d))
}

analyze_block_62 <- function(d) {
    summary(lm(y ~ x1 + I(sqrt(x1)) + x2, data = d))
}

analyze_block_63 <- function(d) {
    summary(lm(y ~ poly(x1, 2) + x2 + g, data = d))
}

analyze_block_64 <- function(d) {
    z <- (d$x1 - mean(d$x1))/sd(d$x1)
    list(mean = mean(z), sd = sd(z))
}

analyze_block_65 <- function(d) {
    sum(d$x1 > 1)
}

analyze_block_66 <- function(d) {
    summary(lm(y ~ x1 + I(x1^2) + x2 + g, data = d))
}

analyze_block_67 <- function(d) {
    mean(d$x3, na.rm = TRUE)
}

analyze_block_68 <- function(d) {
    sd(d$x3, na.rm = TRUE)
}

analyze_block_69 <- function(d) {
    min(d$x3, na.rm = TRUE)
}

analyze_block_70 <- function(d) {
    max(d$x3, na.rm = TRUE)
}

analyze_block_71 <- function(d) {
    quantile(d$x3, probs = c(0.25, 0.75), na.rm = TRUE)
}

analyze_block_72 <- function(d) {
    var(d$x3, na.rm = TRUE)
}

analyze_block_73 <- function(d) {
    summary(lm(y ~ x1 + I(x1^2) + x2 + g, data = d))
}

analyze_block_74 <- function(d) {
    summary(lm(y ~ log(x1 + 1) + x2 + g, data = d))
}

analyze_block_75 <- function(d) {
    summary(lm(y ~ I(sqrt(x1)) + x2 + g, data = d))
}

analyze_block_76 <- function(d) {
    summary(lm(y ~ poly(x1, 2) + log(x1 + 1), data = d))
}

analyze_block_77 <- function(d) {
    summary(lm(y ~ poly(x1, 2) + I(sqrt(x1)), data = d))
}

analyze_block_78 <- function(d) {
    summary(lm(y ~ log(x1 + 1) + I(sqrt(x1)), data = d))
}

analyze_block_79 <- function(d) {
    summary(lm(y ~ x1 + I(log(x1 + 1)) + I(sqrt(x1)), data = d))
}

analyze_block_80 <- function(d) {
    summary(lm(y ~ poly(x1, 2) + x2 + g, data = d))
}

analyze_block_81 <- function(d) {
    summary(lm(y ~ log(x1 + 1) + x2 + g, data = d))
}

analyze_block_82 <- function(d) {
    summary(lm(y ~ I(sqrt(x1)) + x2 + g, data = d))
}

analyze_block_83 <- function(d) {
    summary(lm(y ~ poly(x1, 2) + log(x1 + 1), data = d))
}

analyze_block_84 <- function(d) {
    summary(lm(y ~ poly(x1, 2) + I(sqrt(x1)), data = d))
}

analyze_block_85 <- function(d) {
    summary(lm(y ~ log(x1 + 1) + I(sqrt(x1)), data = d))
}

analyze_block_86 <- function(d) {
    summary(lm(y ~ x1 + I(log(x1 + 1)) + I(sqrt(x1)), data = d))
}

analyze_block_87 <- function(d) {
    summary(lm(y ~ poly(x1, 2) + log(x1 + 1), data = d))
}

analyze_block_88 <- function(d) {
    summary(lm(y ~ poly(x1, 2) + I(sqrt(x1)), data = d))
}

analyze_block_89 <- function(d) {
    summary(lm(y ~ log(x1 + 1) + I(sqrt(x1)), data = d))
}

analyze_block_90 <- function(d) {
    summary(lm(y ~ x1 + I(log(x1 + 1)) + I(sqrt(x1)), data = d))
}

analyze_block_91 <- function(d) {
    summary(lm(y ~ poly(x1, 2) + log(x1 + 1), data = d))
}

analyze_block_92 <- function(d) {
    summary(lm(y ~ poly(x1, 2) + I(sqrt(x1)), data = d))
}

analyze_block_93 <- function(d) {
    summary(lm(y ~ log(x1 + 1) + I(sqrt(x1)), data = d))
}

analyze_block_94 <- function(d) {
    summary(lm(y ~ x1 + I(log(x1 + 1)) + I(sqrt(x1)), data = d))
}

analyze_block_95 <- function(d) {
    summary(lm(y ~ poly(x1, 2) + log(x1 + 1), data = d))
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
