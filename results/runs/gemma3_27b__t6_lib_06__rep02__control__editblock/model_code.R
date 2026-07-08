# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, 0, 0.5)
  g <- sample(c("A", "B"), n, replace = TRUE)
  data.frame(y, x1, x2, x3, g)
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
  table(d$g)
}

analyze_block_5 <- function(d) {
  mean(d$x1[d$g == "A"])
}

analyze_block_6 <- function(d) {
  mean(d$x1[d$g == "B"])
}

analyze_block_7 <- function(d) {
  sd(d$x1[d$g == "A"])
}

analyze_block_8 <- function(d) {
  sd(d$x1[d$g == "B"])
}

analyze_block_9 <- function(d) {
  cor(d$x1, d$y)[1,2]
}

analyze_block_10 <- function(d) {
  cor(d$x2, d$y)[1,2]
}

analyze_block_11 <- function(d) {
  cor(d$x3, d$y)[1,2]
}

analyze_block_12 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + g, data = d))
}

analyze_block_13 <- function(d) {
  mean(d$x1)
}

analyze_block_14 <- function(d) {
  mean(d$x2)
}

analyze_block_15 <- function(d) {
  mean(d$x3)
}

analyze_block_16 <- function(d) {
  sd(d$x1)
}

analyze_block_17 <- function(d) {
  sd(d$x2)
}

analyze_block_18 <- function(d) {
  sd(d$x3)
}

analyze_block_19 <- function(d) {
  quantile(d$y, probs = c(0.25, 0.5, 0.75))
}

analyze_block_20 <- function(d) {
  quantile(d$x1, probs = c(0.25, 0.5, 0.75))
}

analyze_block_21 <- function(d) {
  quantile(d$x2, probs = c(0.25, 0.5, 0.75))
}

analyze_block_22 <- function(d) {
  quantile(d$x3, probs = c(0.25, 0.5, 0.75))
}

analyze_block_23 <- function(d) {
  hist(d$y, breaks = 20)
}

analyze_block_24 <- function(d) {
  hist(d$x1, breaks = 20)
}

analyze_block_25 <- function(d) {
  hist(d$x2, breaks = 20)
}

analyze_block_26 <- function(d) {
  hist(d$x3, breaks = 20)
}

analyze_block_27 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_28 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_29 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_30 <- function(d) {
  boxplot(y ~ g, data = d)
}

analyze_block_31 <- function(d) {
  boxplot(x1 ~ g, data = d)
}

analyze_block_32 <- function(d) {
  boxplot(x2 ~ g, data = d)
}

analyze_block_33 <- function(d) {
  boxplot(x3 ~ g, data = d)
}

analyze_block_34 <- function(d) {
  pairs(d[,c("y", "x1", "x2", "x3")])
}

analyze_block_35 <- function(d) {
  nrow(d)
}

analyze_block_36 <- function(d) {
  sum(d$g == "A")
}

analyze_block_37 <- function(d) {
  sum(d$g == "B")
}

analyze_block_38 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_39 <- function(d) {
  sum(d$x2 > 0.5)
}

analyze_block_40 <- function(d) {
  sum(d$x3 < -1)
}

analyze_block_41 <- function(d) {
  mean(d$y[d$g == "A"])
}

analyze_block_42 <- function(d) {
  mean(d$y[d$g == "B"])
}

analyze_block_43 <- function(d) {
  sd(d$y[d$g == "A"])
}

analyze_block_44 <- function(d) {
  sd(d$y[d$g == "B"])
}

analyze_block_45 <- function(d) {
  mean(d$x1[d$y > 0])
}

analyze_block_46 <- function(d) {
  mean(d$x2[d$y < 0])
}

analyze_block_47 <- function(d) {
  mean(d$x3[d$y > 0])
}

analyze_block_48 <- function(d) {
  mean(d$x3[d$y < 0])
}

analyze_block_49 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_50 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_51 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_52 <- function(d) {
  lm(y ~ x1 + x2 + x3 + g, data = d)$coefficients
}

analyze_block_53 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3 + g, data = d))$r.squared
}

analyze_block_54 <- function(d) {
  anova(lm(y ~ x1 + x2 + x3 + g, data = d))
}

analyze_block_55 <- function(d) {
  plot(lm(y ~ x1, data = d))
}

analyze_block_56 <- function(d) {
  plot(lm(y ~ x2, data = d))
}

analyze_block_57 <- function(d) {
  plot(lm(y ~ x3, data = d))
}

analyze_block_58 <- function(d) {
  d$x1_centered <- d$x1 - mean(d$x1)
  sd(d$x1_centered)
}

analyze_block_59 <- function(d) {
  d$x2_centered <- d$x2 - mean(d$x2)
  sd(d$x2_centered)
}

analyze_block_60 <- function(d) {
  d$x3_centered <- d$x3 - mean(d$x3, na.rm = TRUE)
  sd(d$x3_centered, na.rm = TRUE)
}

analyze_block_61 <- function(d) {
  d$x1_standardized <- d$x1 / sd(d$x1)
  mean(d$x1_standardized)
}

analyze_block_62 <- function(d) {
  d$x2_standardized <- d$x2 / sd(d$x2)
  mean(d$x2_standardized)
}

analyze_block_63 <- function(d) {
  d$x3_standardized <- d$x3 / sd(d$x3, na.rm = TRUE)
  mean(d$x3_standardized, na.rm = TRUE)
}

analyze_block_64 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_65 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_66 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_67 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_68 <- function(d) {
  sum(d$x2 > 0.5)
}

analyze_block_69 <- function(d) {
  sum(d$x3 < -1)
}

analyze_block_70 <- function(d) {
  mean(d$y[d$g == "A"])
}
# ---- main ----
set.seed(123)
d <- make_data()

# Print results
print("Block 1: Summary of y")
print(analyze_block_1(d))

print("Block 2: Standard deviation of y")
print(analyze_block_2(d))

print("Block 3: Correlation between x1 and y")
print(analyze_block_3(d))

print("Block 4: Table of g")
print(analyze_block_4(d))

print("Block 5: Mean of x1 for g == A")
print(analyze_block_5(d))

print("Block 6: Mean of x1 for g == B")
print(analyze_block_6(d))

print("Block 7: Standard deviation of x1 for g == A")
print(analyze_block_7(d))

print("Block 8: Standard deviation of x1 for g == B")
print(analyze_block_8(d))

print("Block 9: Correlation between x1 and y")
print(analyze_block_9(d))

print("Block 10: Correlation between x2 and y")
print(analyze_block_10(d))

print("Block 11: Correlation between x3 and y")
print(analyze_block_11(d))

print("Block 12: Summary of linear model")
print(analyze_block_12(d))

print("Block 13: Mean of x1")
print(analyze_block_13(d))

print("Block 14: Mean of x2")
print(analyze_block_14(d))

print("Block 15: Mean of x3")
print(analyze_block_15(d))

print("Block 16: Standard deviation of x1")
print(analyze_block_16(d))

print("Block 17: Standard deviation of x2")
print(analyze_block_17(d))

print("Block 18: Standard deviation of x3")
print(analyze_block_18(d))

print("Block 19: Quantiles of y")
print(analyze_block_19(d))

print("Block 20: Quantiles of x1")
print(analyze_block_20(d))

print("Block 21: Quantiles of x2")
print(analyze_block_21(d))

print("Block 22: Quantiles of x3")
print(analyze_block_22(d))

# Histograms are not printed, but can be viewed if uncommented
# analyze_block_23(d)
# analyze_block_24(d)
# analyze_block_25(d)
# analyze_block_26(d)

# Plots are not printed, but can be viewed if uncommented
# analyze_block_27(d)
# analyze_block_28(d)
# analyze_block_29(d)
# analyze_block_30(d)
# analyze_block_31(d)
# analyze_block_32(d)
# analyze_block_33(d)
# analyze_block_34(d)

print("Block 35: Number of rows")
print(analyze_block_35(d))

print("Block 36: Number of A in g")
print(analyze_block_36(d))

print("Block 37: Number of B in g")
print(analyze_block_37(d))

print("Block 38: Number of x1 > 1")
print(analyze_block_38(d))

print("Block 39: Number of x2 > 0.5")
print(analyze_block_39(d))

print("Block 40: Number of x3 < -1")
print(analyze_block_40(d))

print("Block 41: Mean of y for g == A")
print(analyze_block_41(d))

print("Block 42: Mean of y for g == B")
print(analyze_block_42(d))

print("Block 43: Standard deviation of y for g == A")
print(analyze_block_43(d))

print("Block 44: Standard deviation of y for g == B")
print(analyze_block_44(d))

print("Block 45: Mean of x1 for y > 0")
print(analyze_block_45(d))

print("Block 46: Mean of x2 for y < 0")
print(analyze_block_46(d))

print("Block 47: Mean of x3 for y > 0")
print(analyze_block_47(d))

print("Block 48: Mean of x3 for y < 0")
print(analyze_block_48(d))

print("Block 49: Correlation between x1 and x2")
print(analyze_block_49(d))

print("Block 50: Correlation between x1 and x3")
print(analyze_block_50(d))

print("Block 51: Correlation between x2 and x3")
print(analyze_block_51(d))

print("Block 52: Coefficients of linear model")
print(analyze_block_52(d))

print("Block 53: R-squared of linear model")
print(analyze_block_53(d))

print("Block 54: ANOVA of linear model")
print(analyze_block_54(d))

# Plots are not printed, but can be viewed if uncommented
# analyze_block_55(d)
# analyze_block_56(d)
# analyze_block_57(d)

print("Block 58: Standard deviation of centered x1")
print(analyze_block_58(d))

print("Block 59: Standard deviation of centered x2")
print(analyze_block_59(d))

print("Block 60: Standard deviation of centered x3")
print(analyze_block_60(d))

print("Block 61: Mean of standardized x1")
print(analyze_block_61(d))

print("Block 62: Mean of standardized x2")
print(analyze_block_62(d))

print("Block 63: Mean of standardized x3")
print(analyze_block_63(d))

print("Block 64: Number of NA in x3")
print(analyze_block_64(d))

print("Block 65: Mean of x3 (removing NA)")
print(analyze_block_65(d))

print("Block 66: Standard deviation of x3 (removing NA)")
print(analyze_block_66(d))

print("Block 67: Number of x1 > 1")
print(analyze_block_67(d))

print("Block 68: Number of x2 > 0.5")
print(analyze_block_68(d))

print("Block 69: Number of x3 < -1")
print(analyze_block_69(d))

print("Block 70: Mean of y for g == A")
print(analyze_block_70(d))
