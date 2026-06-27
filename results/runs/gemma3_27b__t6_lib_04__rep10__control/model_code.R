# ---- functions ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n)
  x3 <- sample(c(0, 1), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 + x3 + rnorm(n, sd = 0.5)
  data.frame(y, x1, x2, x3)
}

analyze_block_1 <- function(d) {
  summary(d$y)
}

analyze_block_2 <- function(d) {
  sd(d$y)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
  table(d$x3)
}

analyze_block_5 <- function(d) {
  mean(d$x2)
}

analyze_block_6 <- function(d) {
  sd(d$x2)
}

analyze_block_7 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_8 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_9 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_10 <- function(d) {
  summary(lm(y ~ x3, data = d))
}

analyze_block_11 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_12 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_13 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_14 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_15 <- function(d) {
  hist(d$y)
}

analyze_block_16 <- function(d) {
  hist(d$x1)
}

analyze_block_17 <- function(d) {
  hist(d$x2)
}

analyze_block_18 <- function(d) {
  hist(d$x3)
}

analyze_block_19 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_20 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_21 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_22 <- function(d) {
  boxplot(d$y ~ d$x3)
}

analyze_block_23 <- function(d) {
  boxplot(d$x1 ~ d$x3)
}

analyze_block_24 <- function(d) {
  boxplot(d$x2 ~ d$x3)
}

analyze_block_25 <- function(d) {
  aggregate(y ~ x3, data = d, mean)
}

analyze_block_26 <- function(d) {
  aggregate(x1 ~ x3, data = d, mean)
}

analyze_block_27 <- function(d) {
  aggregate(x2 ~ x3, data = d, mean)
}

analyze_block_28 <- function(d) {
  nrow(d)
}

analyze_block_29 <- function(d) {
  sum(d$x3)
}

analyze_block_30 <- function(d) {
  mean(d$y)
}

analyze_block_31 <- function(d) {
  median(d$y)
}

analyze_block_32 <- function(d) {
  quantile(d$y, probs = c(0.25, 0.75))
}

analyze_block_33 <- function(d) {
  range(d$y)
}

analyze_block_34 <- function(d) {
  sd(d$y)
}

analyze_block_35 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_36 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_37 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_38 <- function(d) {
  summary(lm(x1 ~ y, data = d))
}

analyze_block_39 <- function(d) {
  summary(lm(x2 ~ y, data = d))
}

analyze_block_40 <- function(d) {
  summary(lm(x3 ~ y, data = d))
}

analyze_block_41 <- function(d) {
  summary(lm(y ~ x1 * x2, data = d))
}

analyze_block_42 <- function(d) {
  summary(lm(y ~ x1 * x3, data = d))
}

analyze_block_43 <- function(d) {
  summary(lm(y ~ x2 * x3, data = d))
}

analyze_block_44 <- function(d) {
  summary(lm(y ~ x1 * x2 * x3, data = d))
}

analyze_block_45 <- function(d) {
  plot(d$y, d$x1, main = "Scatter Plot of y vs x1")
}

analyze_block_46 <- function(d) {
  plot(d$y, d$x2, main = "Scatter Plot of y vs x2")
}

analyze_block_47 <- function(d) {
  plot(d$y, d$x3, main = "Scatter Plot of y vs x3")
}

analyze_block_48 <- function(d) {
  pairs(d)
}

analyze_block_49 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x1, y = y)) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_50 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x2, y = y)) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_51 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x3, y = y)) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_52 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x1, y = y, color = x3)) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_53 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x2, y = y, color = x3)) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_54 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x3, y = y, color = x3)) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_55 <- function(d) {
  aggregate(y ~ x3, data = d, mean)
}

analyze_block_56 <- function(d) {
  aggregate(x1 ~ x3, data = d, mean)
}

analyze_block_57 <- function(d) {
  aggregate(x2 ~ x3, data = d, mean)
}

analyze_block_58 <- function(d) {
  nrow(d)
}

analyze_block_59 <- function(d) {
  sum(d$x3)
}

analyze_block_60 <- function(d) {
  mean(d$y)
}

analyze_block_61 <- function(d) {
  median(d$y)
}

analyze_block_62 <- function(d) {
  quantile(d$y, probs = c(0.25, 0.75))
}

analyze_block_63 <- function(d) {
  range(d$y)
}

analyze_block_64 <- function(d) {
  sd(d$y)
}

analyze_block_65 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_66 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_67 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_68 <- function(d) {
  summary(lm(x1 ~ y, data = d))
}

analyze_block_69 <- function(d) {
  summary(lm(x2 ~ y, data = d))
}

analyze_block_70 <- function(d) {
  summary(lm(x3 ~ y, data = d))
}

analyze_block_71 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_72 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_73 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_74 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_75 <- function(d) {
  hist(d$y)
}

analyze_block_76 <- function(d) {
  hist(d$x1)
}

analyze_block_77 <- function(d) {
  hist(d$x2)
}

analyze_block_78 <- function(d) {
  hist(d$x3)
}

analyze_block_79 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_80 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_81 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_82 <- function(d) {
  boxplot(d$y ~ d$x3)
}

analyze_block_83 <- function(d) {
  boxplot(d$x1 ~ d$x3)
}

analyze_block_84 <- function(d) {
  boxplot(d$x2 ~ d$x3)
}

analyze_block_85 <- function(d) {
  aggregate(y ~ x3, data = d, mean)
}

analyze_block_86 <- function(d) {
  aggregate(x1 ~ x3, data = d, mean)
}

analyze_block_87 <- function(d) {
  aggregate(x2 ~ x3, data = d, mean)
}

analyze_block_88 <- function(d) {
  nrow(d)
}

analyze_block_89 <- function(d) {
  sum(d$x3)
}

analyze_block_90 <- function(d) {
  mean(d$y)
}

analyze_block_91 <- function(d) {
  # Calculate the mean of y grouped by x3
  aggregate(y ~ x3, data = d, mean)
}

analyze_block_92 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(d$x1_std)
}

analyze_block_93 <- function(d) {
  # Count the number of observations where x1 > 0
  sum(d$x1 > 0)
}

analyze_block_94 <- function(d) {
  # Calculate the number of observations where x1 > 0 and x3 == 1
  sum(d$x1 > 0 & d$x3 == 1)
}

analyze_block_95 <- function(d) {
  # Calculate the proportion of observations where x3 == 1
  mean(d$x3)
}

analyze_block_96 <- function(d) {
  # Calculate the number of observations where x2 > 0.5
  sum(d$x2 > 0.5)
}

analyze_block_97 <- function(d) {
  # Calculate the mean of y for observations where x2 > 0.5
  mean(d$y[d$x2 > 0.5])
}

analyze_block_98 <- function(d) {
  # Fit a linear model with y as the dependent variable and x1 and x2 as predictors
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_99 <- function(d) {
  # Fit a linear model with y as the dependent variable and x1, x2, and x3 as predictors
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)
}

analyze_block_100 <- function(d) {
  # Calculate the number of observations where x1 > 0 and x2 > 0.5
  sum(d$x1 > 0 & d$x2 > 0.5)
}

# ---- main ----
d <- make_data()

# Print the results of each analysis
print("Block 1:")
print(analyze_block_1(d))

print("Block 2:")
print(analyze_block_2(d))

print("Block 3:")
print(analyze_block_3(d))

print("Block 4:")
print(analyze_block_4(d))

print("Block 5:")
print(analyze_block_5(d))

print("Block 6:")
print(analyze_block_6(d))

print("Block 7:")
print(analyze_block_7(d))

print("Block 8:")
print(analyze_block_8(d))

print("Block 9:")
print(analyze_block_9(d))

print("Block 10:")
print(analyze_block_10(d))

print("Block 11:")
print(analyze_block_11(d))

print("Block 12:")
print(analyze_block_12(d))

print("Block 13:")
print(analyze_block_13(d))

print("Block 14:")
print(analyze_block_14(d))

print("Block 15:")
analyze_block_15(d)

print("Block 16:")
analyze_block_16(d)

print("Block 17:")
analyze_block_17(d)

print("Block 18:")
analyze_block_18(d)

print("Block 19:")
analyze_block_19(d)

print("Block 20:")
analyze_block_20(d)

print("Block 21:")
analyze_block_21(d)

print("Block 22:")
analyze_block_22(d)

print("Block 23:")
analyze_block_23(d)

print("Block 24:")
analyze_block_24(d)

print("Block 25:")
print(analyze_block_25(d))

print("Block 26:")
print(analyze_block_26(d))

print("Block 27:")
print(analyze_block_27(d))

print("Block 28:")
print(analyze_block_28(d))

print("Block 29:")
print(analyze_block_29(d))

print("Block 30:")
print(analyze_block_30(d))

print("Block 31:")
print(analyze_block_31(d))

print("Block 32:")
print(analyze_block_32(d))

print("Block 33:")
print(analyze_block_33(d))

print("Block 34:")
print(analyze_block_34(d))

print("Block 35:")
print(analyze_block_35(d))

print("Block 36:")
print(analyze_block_36(d))

print("Block 37:")
print(analyze_block_37(d))

print("Block 38:")
print(analyze_block_38(d))

print("Block 39:")
print(analyze_block_39(d))

print("Block 40:")
print(analyze_block_40(d))

print("Block 41:")
print(analyze_block_41(d))

print("Block 42:")
print(analyze_block_42(d))

print("Block 43:")
print(analyze_block_43(d))

print("Block 44:")
print(analyze_block_44(d))

print("Block 45:")
print(analyze_block_45(d))

print("Block 46:")
print(analyze_block_46(d))

print("Block 47:")
print(analyze_block_47(d))

print("Block 48:")
print(analyze_block_48(d))

print("Block 49:")
print(analyze_block_49(d))

print("Block 50:")
print(analyze_block_50(d))

print("Block 51:")
print(analyze_block_51(d))

print("Block 52:")
print(analyze_block_52(d))

print("Block 53:")
print(analyze_block_53(d))

print("Block 54:")
print(analyze_block_54(d))

print("Block 55:")
print(analyze_block_55(d))

print("Block 56:")
print(analyze_block_56(d))

print("Block 57:")
print(analyze_block_57(d))

print("Block 58:")
print(analyze_block_58(d))

print("Block 59:")
print(analyze_block_59(d))

print("Block 60:")
print(analyze_block_60(d))

print("Block 61:")
print(analyze_block_61(d))

print("Block 62:")
print(analyze_block_62(d))

print("Block 63:")
print(analyze_block_63(d))

print("Block 64:")
print(analyze_block_64(d))

print("Block 65:")
print(analyze_block_65(d))

print("Block 66:")
print(analyze_block_66(d))

print("Block 67:")
print(analyze_block_67(d))

print("Block 68:")
print(analyze_block_68(d))

print("Block 69:")
print(analyze_block_69(d))

print("Block 70:")
print(analyze_block_70(d))

print("Block 71:")
print(analyze_block_71(d))

print("Block 72:")
print(analyze_block_72(d))

print("Block 73:")
print(analyze_block_73(d))

print("Block 74:")
print(analyze_block_74(d))

print("Block 75:")
analyze_block_75(d)

print("Block 76:")
analyze_block_76(d)

print("Block 77:")
analyze_block_77(d)

print("Block 78:")
analyze_block_78(d)

print("Block 79:")
analyze_block_79(d)

print("Block 80:")
analyze_block_80(d)

print("Block 81:")
analyze_block_81(d)

print("Block 82:")
analyze_block_82(d)

print("Block 83:")
analyze_block_83(d)

print("Block 84:")
analyze_block_84(d)

print("Block 85:")
print(analyze_block_85(d))

print("Block 86:")
print(analyze_block_86(d))

print("Block 87:")
print(analyze_block_87(d))

print("Block 88:")
print(analyze_block_88(d))

print("Block 89:")
print(analyze_block_89(d))

print("Block 90:")
print(analyze_block_90(d))

print("Block 91:")
print(analyze_block_91(d))

print("Block 92:")
print(analyze_block_92(d))

print("Block 93:")
print(analyze_block_93(d))

print("Block 94:")
print(analyze_block_94(d))

print("Block 95:")
print(analyze_block_95(d))

print("Block 96:")
print(analyze_block_96(d))

print("Block 97:")
print(analyze_block_97(d))

print("Block 98:")
print(analyze_block_98(d))

print("Block 99:")
print(analyze_block_99(d))

print("Block 100:")
print(analyze_block_100(d))
