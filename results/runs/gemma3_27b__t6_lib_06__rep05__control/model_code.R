# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n)
  x3 <- sample(c(1:10, NA), n, replace = TRUE)
  g <- sample(c("A", "B"), n, replace = TRUE)
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, sd = 0.5)
  data.frame(x1, x2, x3, g, y)
}

analyze_block_1 <- function(d) {
  sd(d$x1)
}

analyze_block_2 <- function(d) {
  mean(d$x2)
}

analyze_block_3 <- function(d) {
  table(d$g)
}

analyze_block_4 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  summary(d$y)
}

analyze_block_6 <- function(d) {
  mean(d$x1[d$g == "A"])
}

analyze_block_7 <- function(d) {
  sd(d$x2[d$g == "B"])
}

analyze_block_8 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_9 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_10 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_11 <- function(d) {
  mean(d$x1, na.rm = TRUE)
}

analyze_block_12 <- function(d) {
  sd(d$x2, na.rm = TRUE)
}

analyze_block_13 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_14 <- function(d) {
  median(d$y)
}

analyze_block_15 <- function(d) {
  quantile(d$y, 0.25)
}

analyze_block_16 <- function(d) {
  range(d$x1)
}

analyze_block_17 <- function(d) {
  max(d$x2)
}

analyze_block_18 <- function(d) {
  min(d$y)
}

analyze_block_19 <- function(d) {
  length(unique(d$g))
}

analyze_block_20 <- function(d) {
  mean(d$x1[d$g == "A"], na.rm = TRUE)
}

analyze_block_21 <- function(d) {
  sd(d$x2[d$g == "B"], na.rm = TRUE)
}

analyze_block_22 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_23 <- function(d) {
  summary(d$g)
}

analyze_block_24 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_25 <- function(d) {
  sd(d$y)
}

analyze_block_26 <- function(d) {
  mean(d$x1[d$x2 > 0.5])
}

analyze_block_27 <- function(d) {
  sd(d$x2[d$x1 < -1])
}

analyze_block_28 <- function(d) {
  lm(y ~ x1 * x2, data = d)
}

analyze_block_29 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_30 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_31 <- function(d) {
  mean(d$x1[d$g == "A"], na.rm = TRUE)
}

analyze_block_32 <- function(d) {
  sd(d$x2[d$g == "B"], na.rm = TRUE)
}

analyze_block_33 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_34 <- function(d) {
  summary(d$y)
}

analyze_block_35 <- function(d) {
  mean(d$x1[d$g == "A"])
}

analyze_block_36 <- function(d) {
  sd(d$x2[d$g == "B"])
}

analyze_block_37 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_38 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_39 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_40 <- function(d) {
  mean(d$x1, na.rm = TRUE)
}

analyze_block_41 <- function(d) {
  sd(d$x2, na.rm = TRUE)
}

analyze_block_42 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_43 <- function(d) {
  median(d$y)
}

analyze_block_44 <- function(d) {
  quantile(d$y, 0.25)
}

analyze_block_45 <- function(d) {
  range(d$x1)
}

analyze_block_46 <- function(d) {
  max(d$x2)
}

analyze_block_47 <- function(d) {
  min(d$y)
}

analyze_block_48 <- function(d) {
  length(unique(d$g))
}

analyze_block_49 <- function(d) {
  mean(d$x1[d$g == "A"])
}

analyze_block_50 <- function(d) {
  sd(d$x2[d$g == "B"])
}

analyze_block_51 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_52 <- function(d) {
  summary(d$g)
}

analyze_block_53 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_54 <- function(d) {
  sd(d$y)
}

analyze_block_55 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_56 <- function(d) {
  sd(d$x2[d$x1 > 0])
}

analyze_block_57 <- function(d) {
  lm(y ~ x1 * x2, data = d)
}

analyze_block_58 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_59 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_60 <- function(d) {
  mean(d$x1[d$g == "A"])
}

analyze_block_61 <- function(d) {
  sd(d$x2[d$g == "B"])
}

analyze_block_62 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_63 <- function(d) {
  summary(d$y)
}

analyze_block_64 <- function(d) {
  mean(d$x1[d$g == "A"])
}

analyze_block_65 <- function(d) {
  sd(d$x2[d$g == "B"])
}

analyze_block_66 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_67 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_68 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_69 <- function(d) {
  mean(d$x1, na.rm = TRUE)
}

analyze_block_70 <- function(d) {
  sd(d$x2, na.rm = TRUE)
}

analyze_block_71 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_72 <- function(d) {
  median(d$y)
}

analyze_block_73 <- function(d) {
  quantile(d$y, 0.25)
}

analyze_block_74 <- function(d) {
  range(d$x1)
}

analyze_block_75 <- function(d) {
  max(d$x2)
}

analyze_block_76 <- function(d) {
  min(d$y)
}

analyze_block_77 <- function(d) {
  length(unique(d$g))
}

analyze_block_78 <- function(d) {
  mean(d$x1[d$g == "A"])
}

analyze_block_79 <- function(d) {
  sd(d$x2[d$g == "B"])
}

analyze_block_80 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_81 <- function(d) {
  summary(d$g)
}

analyze_block_82 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_83 <- function(d) {
  sd(d$y)
}

analyze_block_84 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_85 <- function(d) {
  sd(d$x2[d$x1 > 0])
}

analyze_block_86 <- function(d) {
  lm(y ~ x1 * x2, data = d)
}

analyze_block_87 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_88 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_89 <- function(d) {
  mean(d$x1[d$g == "A"])
}

analyze_block_90 <- function(d) {
  sd(d$x2[d$g == "B"])
}

# ---- main ----
set.seed(123)
d <- make_data()

# Calculate the standardized x1
d$x1_std <- d$x1 / sd(d$x1)

# Analyze the data
results <- list(
  block1 = analyze_block_1(d),
  block2 = analyze_block_2(d),
  block3 = analyze_block_3(d),
  block4 = analyze_block_4(d),
  block5 = analyze_block_5(d),
  block6 = analyze_block_6(d),
  block7 = analyze_block_7(d),
  block8 = analyze_block_8(d),
  block9 = analyze_block_9(d),
  block10 = analyze_block_10(d),
  block11 = analyze_block_11(d),
  block12 = analyze_block_12(d),
  block13 = analyze_block_13(d),
  block14 = analyze_block_14(d),
  block15 = analyze_block_15(d),
  block16 = analyze_block_16(d),
  block17 = analyze_block_17(d),
  block18 = analyze_block_18(d),
  block19 = analyze_block_19(d),
  block20 = analyze_block_20(d),
  block21 = analyze_block_21(d),
  block22 = analyze_block_22(d),
  block23 = analyze_block_23(d),
  block24 = analyze_block_24(d),
  block25 = analyze_block_25(d),
  block26 = analyze_block_26(d),
  block27 = analyze_block_27(d),
  block28 = analyze_block_28(d),
  block29 = analyze_block_29(d),
  block30 = analyze_block_30(d),
  block31 = analyze_block_31(d),
  block32 = analyze_block_32(d),
  block33 = analyze_block_33(d),
  block34 = analyze_block_34(d),
  block35 = analyze_block_35(d),
  block36 = analyze_block_36(d),
  block37 = analyze_block_37(d),
  block38 = analyze_block_38(d),
  block39 = analyze_block_39(d),
  block40 = analyze_block_40(d),
  block41 = analyze_block_41(d),
  block42 = analyze_block_42(d),
  block43 = analyze_block_43(d),
  block44 = analyze_block_44(d),
  block45 = analyze_block_45(d),
  block46 = analyze_block_46(d),
  block47 = analyze_block_47(d),
  block48 = analyze_block_48(d),
  block49 = analyze_block_49(d),
  block50 = analyze_block_50(d),
  block51 = analyze_block_51(d),
  block52 = analyze_block_52(d),
  block53 = analyze_block_53(d),
  block54 = analyze_block_54(d),
  block55 = analyze_block_55(d),
  block56 = analyze_block_56(d),
  block57 = analyze_block_57(d),
  block58 = analyze_block_58(d),
  block59 = analyze_block_59(d),
  block60 = analyze_block_60(d),
  block61 = analyze_block_61(d),
  block62 = analyze_block_62(d),
  block63 = analyze_block_63(d),
  block64 = analyze_block_64(d),
  block65 = analyze_block_65(d),
  block66 = analyze_block_66(d),
  block67 = analyze_block_67(d),
  block68 = analyze_block_68(d),
  block69 = analyze_block_69(d),
  block70 = analyze_block_70(d),
  block71 = analyze_block_71(d),
  block72 = analyze_block_72(d),
  block73 = analyze_block_73(d),
  block74 = analyze_block_74(d),
  block75 = analyze_block_75(d),
  block76 = analyze_block_76(d),
  block77 = analyze_block_77(d),
  block78 = analyze_block_78(d),
  block79 = analyze_block_79(d),
  block80 = analyze_block_80(d),
  block81 = analyze_block_81(d),
  block82 = analyze_block_82(d),
  block83 = analyze_block_83(d),
  block84 = analyze_block_84(d),
  block85 = analyze_block_85(d),
  block86 = analyze_block_86(d),
  block87 = analyze_block_87(d),
  block88 = analyze_block_88(d),
  block89 = analyze_block_89(d),
  block90 = analyze_block_90(d)
)

print(results)
