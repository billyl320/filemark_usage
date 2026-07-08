# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n)
  x3 <- rpois(n, 5)
  x3[sample(1:n, 20)] <- NA  # Introduce some missing values
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, 0, 0.5)
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
  table(d$x2 > 0.5)
}

analyze_block_5 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_6 <- function(d) {
  median(d$y)
}

analyze_block_7 <- function(d) {
  quantile(d$y, 0.95)
}

analyze_block_8 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_9 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_10 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_11 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_12 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_13 <- function(d) {
  sd(d$x1)
}

analyze_block_14 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_15 <- function(d) {
  table(d$x1 > 0.5)
}

analyze_block_16 <- function(d) {
  median(d$x3, na.rm = TRUE)
}

analyze_block_17 <- function(d) {
  quantile(d$x1, 0.95)
}

analyze_block_18 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_19 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_20 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_21 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_22 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_23 <- function(d) {
  sd(d$x2)
}

analyze_block_24 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_25 <- function(d) {
  table(d$x3 > 0.5)
}

analyze_block_26 <- function(d) {
  median(d$y)
}

analyze_block_27 <- function(d) {
  quantile(d$x2, 0.95)
}

analyze_block_28 <- function(d) {
  hist(d$y, breaks = 10)
}

analyze_block_29 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_30 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_31 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_32 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_33 <- function(d) {
  sd(d$y)
}

analyze_block_34 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_35 <- function(d) {
  table(d$x2 > 0.5)
}

analyze_block_36 <- function(d) {
  median(d$x1, na.rm = TRUE)
}

analyze_block_37 <- function(d) {
  quantile(d$y, 0.95)
}

analyze_block_38 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_39 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_40 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_41 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_42 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_43 <- function(d) {
  sd(d$x1)
}

analyze_block_44 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_45 <- function(d) {
  table(d$x1 > 0.5)
}

analyze_block_46 <- function(d) {
  median(d$x3, na.rm = TRUE)
}

analyze_block_47 <- function(d) {
  quantile(d$x1, 0.95)
}

analyze_block_48 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_49 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_50 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_51 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_52 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_53 <- function(d) {
  sd(d$x2)
}

analyze_block_54 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_55 <- function(d) {
  table(d$x3 > 0.5)
}

analyze_block_56 <- function(d) {
  median(d$y)
}

analyze_block_57 <- function(d) {
  quantile(d$x2, 0.95)
}

analyze_block_58 <- function(d) {
  hist(d$y, breaks = 10)
}

analyze_block_59 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_60 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_61 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_62 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_63 <- function(d) {
  sd(d$y)
}

analyze_block_64 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_65 <- function(d) {
  table(d$x2 > 0.5)
}

analyze_block_66 <- function(d) {
  median(d$x1, na.rm = TRUE)
}

analyze_block_67 <- function(d) {
  quantile(d$y, 0.95)
}

analyze_block_68 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_69 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_70 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_71 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_72 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_73 <- function(d) {
  sd(d$x1)
}

analyze_block_74 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_75 <- function(d) {
  table(d$x1 > 0.5)
}

analyze_block_76 <- function(d) {
  median(d$x3, na.rm = TRUE)
}

analyze_block_77 <- function(d) {
  quantile(d$x1, 0.95)
}

analyze_block_78 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_79 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_80 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_81 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_82 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_83 <- function(d) {
  sd(d$x2)
}

analyze_block_84 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_85 <- function(d) {
  table(d$x3 > 0.5)
}

analyze_block_86 <- function(d) {
  median(d$y)
}

analyze_block_87 <- function(d) {
  quantile(d$x2, 0.95)
}

analyze_block_88 <- function(d) {
  hist(d$y, breaks = 10)
}

analyze_block_89 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_90 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_91 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_92 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_93 <- function(d) {
  sd(d$y)
}

analyze_block_94 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_95 <- function(d) {
  table(d$x2 > 0.5)
}

analyze_block_96 <- function(d) {
  median(d$x1, na.rm = TRUE)
}

analyze_block_97 <- function(d) {
  quantile(d$y, 0.95)
}

analyze_block_98 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_99 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_100 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

# ---- main ----
data <- make_data()

# Calculate and print the standardized x1
standardized_x1 <- d$x1 / sd(d$x1)

# Print the results
print(analyze_block_1(data))
print(analyze_block_2(data))
print(analyze_block_3(data))
print(analyze_block_4(data))
print(analyze_block_5(data))
print(analyze_block_6(data))
print(analyze_block_7(data))
print(analyze_block_8(data))
print(analyze_block_9(data))
print(analyze_block_10(data))
print(analyze_block_11(data))
print(analyze_block_12(data))
print(analyze_block_13(data))
print(analyze_block_14(data))
print(analyze_block_15(data))
print(analyze_block_16(data))
print(analyze_block_17(data))
print(analyze_block_18(data))
print(analyze_block_19(data))
print(analyze_block_20(data))
print(analyze_block_21(data))
print(analyze_block_22(data))
print(analyze_block_23(data))
print(analyze_block_24(data))
print(analyze_block_25(data))
print(analyze_block_26(data))
print(analyze_block_27(data))
print(analyze_block_28(data))
print(analyze_block_29(data))
print(analyze_block_30(data))
print(analyze_block_31(data))
print(analyze_block_32(data))
print(analyze_block_33(data))
print(analyze_block_34(data))
print(analyze_block_35(data))
print(analyze_block_36(data))
print(analyze_block_37(data))
print(analyze_block_38(data))
print(analyze_block_39(data))
print(analyze_block_40(data))
print(analyze_block_41(data))
print(analyze_block_42(data))
print(analyze_block_43(data))
print(analyze_block_44(data))
print(analyze_block_45(data))
print(analyze_block_46(data))
print(analyze_block_47(data))
print(analyze_block_48(data))
print(analyze_block_49(data))
print(analyze_block_50(data))
print(analyze_block_51(data))
print(analyze_block_52(data))
print(analyze_block_53(data))
print(analyze_block_54(data))
print(analyze_block_55(data))
print(analyze_block_56(data))
print(analyze_block_57(data))
print(analyze_block_58(data))
print(analyze_block_59(data))
print(analyze_block_60(data))
print(analyze_block_61(data))
print(analyze_block_62(data))
print(analyze_block_63(data))
print(analyze_block_64(data))
print(analyze_block_65(data))
print(analyze_block_66(data))
print(analyze_block_67(data))
print(analyze_block_68(data))
print(analyze_block_69(data))
print(analyze_block_70(data))
print(analyze_block_71(data))
print(analyze_block_72(data))
print(analyze_block_73(data))
print(analyze_block_74(data))
print(analyze_block_75(data))
print(analyze_block_76(data))
print(analyze_block_77(data))
print(analyze_block_78(data))
print(analyze_block_79(data))
print(analyze_block_80(data))
print(analyze_block_81(data))
print(analyze_block_82(data))
print(analyze_block_83(data))
print(analyze_block_84(data))
print(analyze_block_85(data))
print(analyze_block_86(data))
print(analyze_block_87(data))
print(analyze_block_88(data))
print(analyze_block_89(data))
print(analyze_block_90(data))
print(analyze_block_91(data))
print(analyze_block_92(data))
print(analyze_block_93(data))
print(analyze_block_94(data))
print(analyze_block_95(data))
print(analyze_block_96(data))
print(analyze_block_97(data))
print(analyze_block_98(data))
print(analyze_block_99(data))
print(analyze_block_100(data))
