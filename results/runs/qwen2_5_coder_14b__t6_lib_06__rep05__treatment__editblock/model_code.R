# ---- data generation ----

make_data <- function() {
  set.seed(42)
  n <- sample(50:100, 1)
  x1 <- rnorm(n)
  x2 <- runif(n)
  x3 <- rexp(n)
  g <- factor(sample(c("A", "B"), n, replace = TRUE))
  data.frame(x1, x2, x3, g)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # [block 1]
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  # [block 2]
  var(d$x2)
}

analyze_block_3 <- function(d) {
  # [block 3]
  sd(d$x3)
}

analyze_block_4 <- function(d) {
  # [block 4]
  table(d$g)
}

analyze_block_5 <- function(d) {
  # [block 5]
  cor(d$x1, d$x2)
}

analyze_block_6 <- function(d) {
  # [block 6]
  mean(d$x3, na.rm = TRUE)
}

analyze_block_7 <- function(d) {
  # [block 7]
  median(d$x1)
}

analyze_block_8 <- function(d) {
  # [block 8]
  quantile(d$x2, probs = c(0.25, 0.5, 0.75))
}

analyze_block_9 <- function(d) {
  # [block 9]
  IQR(d$x3)
}

analyze_block_10 <- function(d) {
  # [block 10]
  range(d$g)
}

analyze_block_11 <- function(d) {
  # [block 11]
  min(d$x1)
}

analyze_block_12 <- function(d) {
  # [block 12]
  max(d$x2)
}

analyze_block_13 <- function(d) {
  # [block 13]
  sum(d$g == "A")
}

analyze_block_14 <- function(d) {
  # [block 14]
  prop.table(table(d$g))
}

analyze_block_15 <- function(d) {
  # [block 15]
  t.test(d$x1 ~ d$g)
}

analyze_block_16 <- function(d) {
  # [block 16]
  lm(y ~ x1 + x2, data = d)
}

analyze_block_17 <- function(d) {
  # [block 17]
  aggregate(x3 ~ g, data = d, mean)
}

analyze_block_18 <- function(d) {
  # [block 18]
  by(d$x1, d$g, summary)
}

analyze_block_19 <- function(d) {
  # [block 19]
  with(d, t.test(x1 ~ g))
}

analyze_block_20 <- function(d) {
  # [block 20]
  cnt <- sum(d$x1 > 1)
  cnt
}

analyze_block_21 <- function(d) {
  # [block 21]
  sd(d$x2)
}

analyze_block_22 <- function(d) {
  # [block 22]
  mean(d$x3, na.rm = TRUE)
}

analyze_block_23 <- function(d) {
  # [block 23]
  table(d$g)
}

analyze_block_24 <- function(d) {
  # [block 24]
  cor(d$x1, d$x2)
}

analyze_block_25 <- function(d) {
  # [block 25]
  mean(d$x3, na.rm = TRUE)
}

analyze_block_26 <- function(d) {
  # [block 26]
  median(d$x1)
}

analyze_block_27 <- function(d) {
  # [block 27]
  quantile(d$x2, probs = c(0.25, 0.5, 0.75))
}

analyze_block_28 <- function(d) {
  # [block 28]
  IQR(d$x3)
}

analyze_block_29 <- function(d) {
  # [block 29]
  range(d$g)
}

analyze_block_30 <- function(d) {
  # [block 30]
  min(d$x1)
}

analyze_block_31 <- function(d) {
  # [block 31]
  max(d$x2)
}

analyze_block_32 <- function(d) {
  # [block 32]
  sum(d$g == "A")
}

analyze_block_33 <- function(d) {
  # [block 33]
  prop.table(table(d$g))
}

analyze_block_34 <- function(d) {
  # [block 34]
  t.test(d$x1 ~ d$g)
}

analyze_block_35 <- function(d) {
  # [block 35]
  lm(y ~ x1 + x2, data = d)
}

analyze_block_36 <- function(d) {
  # [block 36]
  aggregate(x3 ~ g, data = d, mean)
}

analyze_block_37 <- function(d) {
  # [block 37]
  mu <- mean(d$x3, na.rm = TRUE)
  mu
}

analyze_block_38 <- function(d) {
  # [block 38]
  sd(d$x1)
}

analyze_block_39 <- function(d) {
  # [block 39]
  cor(d$x2, d$x3)
}

analyze_block_40 <- function(d) {
  # [block 40]
  mean(d$g == "B")
}

analyze_block_41 <- function(d) {
  # [block 41]
  by(d$x2, d$g, sd)
}

analyze_block_42 <- function(d) {
  # [block 42]
  with(d, t.test(x2 ~ g))
}

analyze_block_43 <- function(d) {
  # [block 43]
  lm(y ~ x1 + x3, data = d)
}

analyze_block_44 <- function(d) {
  # [block 44]
  aggregate(x1 ~ g, data = d, median)
}

analyze_block_45 <- function(d) {
  # [block 45]
  by(d$x3, d$g, quantile, probs = c(0.25, 0.75))
}

analyze_block_46 <- function(d) {
  # [block 46]
  range(d$x1)
}

analyze_block_47 <- function(d) {
  # [block 47]
  max(d$x3)
}

analyze_block_48 <- function(d) {
  # [block 48]
  sum(d$g == "B")
}

analyze_block_49 <- function(d) {
  # [block 49]
  prop.table(table(d$g))
}

analyze_block_50 <- function(d) {
  # [block 50]
  t.test(d$x2 ~ d$g)
}

analyze_block_51 <- function(d) {
  # [block 51]
  lm(y ~ x2 + x3, data = d)
}

analyze_block_52 <- function(d) {
  # [block 52]
  aggregate(x1 ~ g, data = d, mean)
}

analyze_block_53 <- function(d) {
  # [block 53]
  by(d$x2, d$g, summary)
}

analyze_block_54 <- function(d) {
  # [block 54]
  with(d, t.test(x1 ~ g))
}

analyze_block_55 <- function(d) {
  # [block 55]
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_56 <- function(d) {
  # [block 56]
  aggregate(x3 ~ g, data = d, median)
}

analyze_block_57 <- function(d) {
  # [block 57]
  by(d$x1, d$g, quantile, probs = c(0.25, 0.75))
}

analyze_block_58 <- function(d) {
  # [block 58]
  range(d$x3)
}

analyze_block_59 <- function(d) {
  # [block 59]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  z
}

analyze_block_60 <- function(d) {
  # [block 60]
  cor(d$x2, d$x3)
}

analyze_block_61 <- function(d) {
  # [block 61]
  mean(d$g == "A")
}

analyze_block_62 <- function(d) {
  # [block 62]
  by(d$x3, d$g, sd)
}

analyze_block_63 <- function(d) {
  # [block 63]
  with(d, t.test(x3 ~ g))
}

analyze_block_64 <- function(d) {
  # [block 64]
  lm(y ~ x1 + x2, data = d)
}

analyze_block_65 <- function(d) {
  # [block 65]
  cnt <- sum(d$x1 > 1)
  cnt
}

analyze_block_66 <- function(d) {
  # [block 66]
  sd(d$x3)
}

analyze_block_67 <- function(d) {
  # [block 67]
  mean(d$x2, na.rm = TRUE)
}

analyze_block_68 <- function(d) {
  # [block 68]
  table(d$g)
}

analyze_block_69 <- function(d) {
  # [block 69]
  cor(d$x1, d$x3)
}

analyze_block_70 <- function(d) {
  # [block 70]
  mean(d$g == "B")
}

analyze_block_71 <- function(d) {
  # [block 71]
  by(d$x2, d$g, summary)
}

analyze_block_72 <- function(d) {
  # [block 72]
  with(d, t.test(x2 ~ g))
}

analyze_block_73 <- function(d) {
  # [block 73]
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_74 <- function(d) {
  # [block 74]
  aggregate(x3 ~ g, data = d, median)
}

analyze_block_75 <- function(d) {
  # [block 75]
  by(d$x1, d$g, quantile, probs = c(0.25, 0.75))
}

analyze_block_76 <- function(d) {
  # [block 76]
  range(d$x3)
}

analyze_block_77 <- function(d) {
  # [block 77]
  max(d$x1)
}

analyze_block_78 <- function(d) {
  # [block 78]
  sum(d$g == "A")
}

analyze_block_79 <- function(d) {
  # [block 79]
  prop.table(table(d$g))
}

analyze_block_80 <- function(d) {
  # [block 80]
  t.test(d$x3 ~ d$g)
}

# ---- driver code ----

d <- make_data()

res <- list(
  analyze_block_1(d),
  analyze_block_2(d),
  analyze_block_3(d),
  analyze_block_4(d),
  analyze_block_5(d),
  analyze_block_6(d),
  analyze_block_7(d),
  analyze_block_8(d),
  analyze_block_9(d),
  analyze_block_10(d),
  analyze_block_11(d),
  analyze_block_12(d),
  analyze_block_13(d),
  analyze_block_14(d),
  analyze_block_15(d),
  analyze_block_16(d),
  analyze_block_17(d),
  analyze_block_18(d),
  analyze_block_19(d),
  analyze_block_20(d),
  analyze_block_21(d),
  analyze_block_22(d),
  analyze_block_23(d),
  analyze_block_24(d),
  analyze_block_25(d),
  analyze_block_26(d),
  analyze_block_27(d),
  analyze_block_28(d),
  analyze_block_29(d),
  analyze_block_30(d),
  analyze_block_31(d),
  analyze_block_32(d),
  analyze_block_33(d),
  analyze_block_34(d),
  analyze_block_35(d),
  analyze_block_36(d),
  analyze_block_37(d),
  analyze_block_38(d),
  analyze_block_39(d),
  analyze_block_40(d),
  analyze_block_41(d),
  analyze_block_42(d),
  analyze_block_43(d),
  analyze_block_44(d),
  analyze_block_45(d),
  analyze_block_46(d),
  analyze_block_47(d),
  analyze_block_48(d),
  analyze_block_49(d),
  analyze_block_50(d),
  analyze_block_51(d),
  analyze_block_52(d),
  analyze_block_53(d),
  analyze_block_54(d),
  analyze_block_55(d),
  analyze_block_56(d),
  analyze_block_57(d),
  analyze_block_58(d),
  analyze_block_59(d),
  analyze_block_60(d),
  analyze_block_61(d),
  analyze_block_62(d),
  analyze_block_63(d),
  analyze_block_64(d),
  analyze_block_65(d),
  analyze_block_66(d),
  analyze_block_67(d),
  analyze_block_68(d),
  analyze_block_69(d),
  analyze_block_70(d),
  analyze_block_71(d),
  analyze_block_72(d),
  analyze_block_73(d),
  analyze_block_74(d),
  analyze_block_75(d),
  analyze_block_76(d),
  analyze_block_77(d),
  analyze_block_78(d),
  analyze_block_79(d),
  analyze_block_80(d)
)

# Print results
print(res)
