# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x4 <- sample(c(0, 1), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 - x3 + 0.2*x4 + rnorm(n, 0, 0.5)
  data.frame(x1, x2, x3, x4, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  quantile(d$x1, probs = c(0.25, 0.5, 0.75))
}

analyze_block_4 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_5 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  summary(d$x2)
}

analyze_block_7 <- function(d) {
  sd(d$x2)
}

analyze_block_8 <- function(d) {
  quantile(d$x2, probs = c(0.25, 0.5, 0.75))
}

analyze_block_9 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_10 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_11 <- function(d) {
  summary(d$x3)
}

analyze_block_12 <- function(d) {
  sd(d$x3)
}

analyze_block_13 <- function(d) {
  quantile(d$x3, probs = c(0.25, 0.5, 0.75))
}

analyze_block_14 <- function(d) {
  hist(d$x3, breaks = 10)
}

analyze_block_15 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_16 <- function(d) {
  summary(d$x4)
}

analyze_block_17 <- function(d) {
  sd(d$x4)
}

analyze_block_18 <- function(d) {
  quantile(d$x4, probs = c(0.25, 0.5, 0.75))
}

analyze_block_19 <- function(d) {
  hist(d$x4, breaks = 10)
}

analyze_block_20 <- function(d) {
  cor(d$x4, d$y)
}

analyze_block_21 <- function(d) {
  summary(d$y)
}

analyze_block_22 <- function(d) {
  sd(d$y)
}

analyze_block_23 <- function(d) {
  quantile(d$y, probs = c(0.25, 0.5, 0.75))
}

analyze_block_24 <- function(d) {
  hist(d$y, breaks = 10)
}

analyze_block_25 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_26 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_27 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_28 <- function(d) {
  plot(d$x4, d$y)
}

analyze_block_29 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_30 <- function(d) {
  model <- lm(y ~ x1 + x3, data = d)
  summary(model)
}

analyze_block_31 <- function(d) {
  model <- lm(y ~ x1 + x4, data = d)
  summary(model)
}

analyze_block_32 <- function(d) {
  model <- lm(y ~ x2 + x3, data = d)
  summary(model)
}

analyze_block_33 <- function(d) {
  model <- lm(y ~ x2 + x4, data = d)
  summary(model)
}

analyze_block_34 <- function(d) {
  model <- lm(y ~ x3 + x4, data = d)
  summary(model)
}

analyze_block_35 <- function(d) {
  nrow(d[d$x1 > 1, ])
}

analyze_block_36 <- function(d) {
  nrow(d[d$x2 > 1, ])
}

analyze_block_37 <- function(d) {
  nrow(d[d$x3 > 1, ])
}

analyze_block_38 <- function(d) {
  nrow(d[d$x4 > 1, ])
}

analyze_block_39 <- function(d) {
  nrow(d[d$y > 1, ])
}

analyze_block_40 <- function(d) {
  nrow(d[d$x1 > 0, ])
}

analyze_block_41 <- function(d) {
  nrow(d[d$x2 > 0, ])
}

analyze_block_42 <- function(d) {
  nrow(d[d$x3 > 0, ])
}

analyze_block_43 <- function(d) {
  nrow(d[d$x4 > 0, ])
}

analyze_block_44 <- function(d) {
  nrow(d[d$y > 0, ])
}

analyze_block_45 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$r.squared
}

analyze_block_46 <- function(d) {
  model <- lm(y ~ x1 + x3, data = d)
  summary(model)$r.squared
}

analyze_block_47 <- function(d) {
  model <- lm(y ~ x1 + x4, data = d)
  summary(model)$r.squared
}

analyze_block_48 <- function(d) {
  model <- lm(y ~ x2 + x3, data = d)
  summary(model)$r.squared
}

analyze_block_49 <- function(d) {
  model <- lm(y ~ x2 + x4, data = d)
  summary(model)$r.squared
}

analyze_block_50 <- function(d) {
  model <- lm(y ~ x3 + x4, data = d)
  summary(model)$r.squared
}

analyze_block_51 <- function(d) {
  aggregate(y ~ x4, data = d, mean)
}

analyze_block_52 <- function(d) {
  aggregate(y ~ x1, data = d, mean)
}

analyze_block_53 <- function(d) {
  aggregate(y ~ x2, data = d, mean)
}

analyze_block_54 <- function(d) {
  aggregate(y ~ x3, data = d, mean)
}

analyze_block_55 <- function(d) {
  aggregate(y ~ x4, data = d, median)
}

analyze_block_56 <- function(d) {
  aggregate(y ~ x1, data = d, median)
}

analyze_block_57 <- function(d) {
  aggregate(y ~ x2, data = d, median)
}

analyze_block_58 <- function(d) {
  aggregate(y ~ x3, data = d, median)
}

analyze_block_59 <- function(d) {
  mean(d$x1, na.rm = TRUE)
}

analyze_block_60 <- function(d) {
  mean(d$x2, na.rm = TRUE)
}

analyze_block_61 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_62 <- function(d) {
  mean(d$x4, na.rm = TRUE)
}

analyze_block_63 <- function(d) {
  mean(d$y, na.rm = TRUE)
}

analyze_block_64 <- function(d) {
  sd(d$x1, na.rm = TRUE)
}

analyze_block_65 <- function(d) {
  sd(d$x2, na.rm = TRUE)
}

analyze_block_66 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_67 <- function(d) {
  sd(d$x4, na.rm = TRUE)
}

analyze_block_68 <- function(d) {
  sd(d$y, na.rm = TRUE)
}

analyze_block_69 <- function(d) {
  cor(d$x1, d$y, use = "complete.obs")
}

analyze_block_70 <- function(d) {
  cor(d$x2, d$y, use = "complete.obs")
}

analyze_block_71 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_72 <- function(d) {
  cor(d$x4, d$y, use = "complete.obs")
}

analyze_block_73 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  anova(model)
}

analyze_block_74 <- function(d) {
  model <- lm(y ~ x1 + x3, data = d)
  anova(model)
}

analyze_block_75 <- function(d) {
  model <- lm(y ~ x1 + x4, data = d)
  anova(model)
}

analyze_block_76 <- function(d) {
  model <- lm(y ~ x2 + x3, data = d)
  anova(model)
}

analyze_block_77 <- function(d) {
  model <- lm(y ~ x2 + x4, data = d)
  anova(model)
}

analyze_block_78 <- function(d) {
  model <- lm(y ~ x3 + x4, data = d)
  anova(model)
}

analyze_block_79 <- function(d) {
  # Group by x4 and calculate the mean of y for each group
  aggregate(y ~ x4, data = d, FUN = mean)
}

analyze_block_80 <- function(d) {
  # Group by x1 and calculate the mean of y for each group
  aggregate(y ~ x1, data = d, FUN = mean)
}

analyze_block_81 <- function(d) {
  # Group by x2 and calculate the mean of y for each group
  aggregate(y ~ x2, data = d, FUN = mean)
}

analyze_block_82 <- function(d) {
  # Group by x3 and calculate the mean of y for each group
  aggregate(y ~ x3, data = d, FUN = mean)
}

analyze_block_83 <- function(d) {
  # Calculate the mean of x3, handling NAs
  mean(d$x3, na.rm = TRUE)
}

analyze_block_84 <- function(d) {
  # Calculate the standard deviation of x3, handling NAs
  sd(d$x3, na.rm = TRUE)
}

analyze_block_85 <- function(d) {
  # Calculate the correlation between x3 and y, handling NAs
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_86 <- function(d) {
  # Fit a linear model with x3 and y
  model <- lm(y ~ x3, data = d)
  summary(model)$r.squared
}

analyze_block_87 <- function(d) {
  # Calculate the number of rows where x3 is greater than 1
  nrow(d[d$x3 > 1, ])
}

analyze_block_88 <- function(d) {
  # Calculate the number of rows where y is greater than 1
  nrow(d[d$y > 1, ])
}

analyze_block_89 <- function(d) {
  # Calculate the mean of y for each level of x4
  tapply(d$y, d$x4, mean)
}

analyze_block_90 <- function(d) {
  # Calculate the mean of y for each level of x1
  tapply(d$y, d$x1, mean)
}

# ---- main ----
data <- make_data()

# Print the results of each analysis
print("Block 1:")
print(analyze_block_1(data))

print("Block 2:")
print(analyze_block_2(data))

print("Block 3:")
print(analyze_block_3(data))

print("Block 4:")
print(analyze_block_4(data))

print("Block 5:")
print(analyze_block_5(data))

print("Block 6:")
print(analyze_block_6(data))

print("Block 7:")
print(analyze_block_7(data))

print("Block 8:")
print(analyze_block_8(data))

print("Block 9:")
print(analyze_block_9(data))

print("Block 10:")
print(analyze_block_10(data))

print("Block 11:")
print(analyze_block_11(data))

print("Block 12:")
print(analyze_block_12(data))

print("Block 13:")
print(analyze_block_13(data))

print("Block 14:")
print(analyze_block_14(data))

print("Block 15:")
print(analyze_block_15(data))

print("Block 16:")
print(analyze_block_16(data))

print("Block 17:")
print(analyze_block_17(data))

print("Block 18:")
print(analyze_block_18(data))

print("Block 19:")
print(analyze_block_19(data))

print("Block 20:")
print(analyze_block_20(data))

print("Block 21:")
print(analyze_block_21(data))

print("Block 22:")
print(analyze_block_22(data))

print("Block 23:")
print(analyze_block_23(data))

print("Block 24:")
print(analyze_block_24(data))

print("Block 25:")
print(analyze_block_25(data))

print("Block 26:")
print(analyze_block_26(data))

print("Block 27:")
print(analyze_block_27(data))

print("Block 28:")
print(analyze_block_28(data))

print("Block 29:")
print(analyze_block_29(data))

print("Block 30:")
print(analyze_block_30(data))

print("Block 31:")
print(analyze_block_31(data))

print("Block 32:")
print(analyze_block_32(data))

print("Block 33:")
print(analyze_block_33(data))

print("Block 34:")
print(analyze_block_34(data))

print("Block 35:")
print(analyze_block_35(data))

print("Block 36:")
print(analyze_block_36(data))

print("Block 37:")
print(analyze_block_37(data))

print("Block 38:")
print(analyze_block_38(data))

print("Block 39:")
print(analyze_block_39(data))

print("Block 40:")
print(analyze_block_40(data))

print("Block 41:")
print(analyze_block_41(data))

print("Block 42:")
print(analyze_block_42(data))

print("Block 43:")
print(analyze_block_43(data))

print("Block 44:")
print(analyze_block_44(data))

print("Block 45:")
print(analyze_block_45(data))

print("Block 46:")
print(analyze_block_46(data))

print("Block 47:")
print(analyze_block_47(data))

print("Block 48:")
print(analyze_block_48(data))

print("Block 49:")
print(analyze_block_49(data))

print("Block 50:")
print(analyze_block_50(data))

print("Block 51:")
print(analyze_block_51(data))

print("Block 52:")
print(analyze_block_52(data))

print("Block 53:")
print(analyze_block_53(data))

print("Block 54:")
print(analyze_block_54(data))

print("Block 55:")
print(analyze_block_55(data))

print("Block 56:")
print(analyze_block_56(data))

print("Block 57:")
print(analyze_block_57(data))

print("Block 58:")
print(analyze_block_58(data))

print("Block 59:")
print(analyze_block_59(data))

print("Block 60:")
print(analyze_block_60(data))

print("Block 61:")
print(analyze_block_61(data))

print("Block 62:")
print(analyze_block_62(data))

print("Block 63:")
print(analyze_block_63(data))

print("Block 64:")
print(analyze_block_64(data))

print("Block 65:")
print(analyze_block_65(data))

print("Block 66:")
print(analyze_block_66(data))

print("Block 67:")
print(analyze_block_67(data))

print("Block 68:")
print(analyze_block_68(data))

print("Block 69:")
print(analyze_block_69(data))

print("Block 70:")
print(analyze_block_70(data))

print("Block 71:")
print(analyze_block_71(data))

print("Block 72:")
print(analyze_block_72(data))

print("Block 73:")
print(analyze_block_73(data))

print("Block 74:")
print(analyze_block_74(data))

print("Block 75:")
print(analyze_block_75(data))

print("Block 76:")
print(analyze_block_76(data))

print("Block 77:")
print(analyze_block_77(data))

print("Block 78:")
print(analyze_block_78(data))

print("Block 79:")
print(analyze_block_79(data))

print("Block 80:")
print(analyze_block_80(data))

print("Block 81:")
print(analyze_block_81(data))

print("Block 82:")
print(analyze_block_82(data))

print("Block 83:")
print(analyze_block_83(data))

print("Block 84:")
print(analyze_block_84(data))

print("Block 85:")
print(analyze_block_85(data))

print("Block 86:")
print(analyze_block_86(data))

print("Block 87:")
print(analyze_block_87(data))

print("Block 88:")
print(analyze_block_88(data))

print("Block 89:")
print(analyze_block_89(data))

print("Block 90:")
print(analyze_block_90(data))
