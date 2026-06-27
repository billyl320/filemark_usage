# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + x2 - 0.5*x3 + rnorm(n, sd = 0.5)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  data.frame(x1, x2, x3, y, g)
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
  mean(d$y)
}

analyze_block_5 <- function(d) {
  table(d$g)
}

analyze_block_6 <- function(d) {
  aggregate(y ~ g, data = d, mean)
}

analyze_block_7 <- function(d) {
  sd(d$y)
}

analyze_block_8 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_9 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_10 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_11 <- function(d) {
  boxplot(y ~ g, data = d)
}

analyze_block_12 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_13 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_14 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_15 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_16 <- function(d) {
  summary(lm(y ~ x3, data = d))
}

analyze_block_17 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_18 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_19 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_20 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_21 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_22 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_23 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_24 <- function(d) {
  plot(d$x1, d$x2)
}

analyze_block_25 <- function(d) {
  plot(d$x1, d$x3)
}

analyze_block_26 <- function(d) {
  plot(d$x2, d$x3)
}

analyze_block_27 <- function(d) {
  aggregate(y ~ g, data = d, mean)
}

analyze_block_28 <- function(d) {
  aggregate(y ~ g, data = d, sd)
}

analyze_block_29 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

analyze_block_30 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_31 <- function(d) {
  summary(lm(y ~ x3, data = d))
}

analyze_block_32 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_33 <- function(d) {
  hist(d$y, breaks = 10)
}

analyze_block_34 <- function(d) {
  boxplot(x1 ~ g, data = d)
}

analyze_block_35 <- function(d) {
  boxplot(x2 ~ g, data = d)
}

analyze_block_36 <- function(d) {
  boxplot(x3 ~ g, data = d)
}

analyze_block_37 <- function(d) {
  plot(d$x1, d$y, col = d$g)
}

analyze_block_38 <- function(d) {
  plot(d$x2, d$y, col = d$g)
}

analyze_block_39 <- function(d) {
  plot(d$x3, d$y, col = d$g)
}

analyze_block_40 <- function(d) {
  aggregate(y ~ g, data = d, mean)
}

analyze_block_41 <- function(d) {
  aggregate(x1 ~ g, data = d, mean)
}

analyze_block_42 <- function(d) {
  aggregate(x2 ~ g, data = d, mean)
}

analyze_block_43 <- function(d) {
  aggregate(x3 ~ g, data = d, mean)
}

analyze_block_44 <- function(d) {
  summary(lm(y ~ x1 * g, data = d))
}

analyze_block_45 <- function(d) {
  summary(lm(y ~ x2 * g, data = d))
}

analyze_block_46 <- function(d) {
  summary(lm(y ~ x3 * g, data = d))
}

analyze_block_47 <- function(d) {
  sd(d$x1)
}

analyze_block_48 <- function(d) {
  sd(d$x2)
}

analyze_block_49 <- function(d) {
  sd(d$x3)
}

analyze_block_50 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_51 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_52 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_53 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_54 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_55 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_56 <- function(d) {
  mean(d$y)
}

analyze_block_57 <- function(d) {
  sd(d$y)
}

analyze_block_58 <- function(d) {
  table(d$g)
}

analyze_block_59 <- function(d) {
  aggregate(y ~ g, data = d, mean)
}

analyze_block_60 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_61 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_62 <- function(d) {
  boxplot(y ~ g, data = d)
}

analyze_block_63 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_64 <- function(d) {
  summary(lm(y ~ x2, data = d))
}

analyze_block_65 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_66 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_67 <- function(d) {
  summary(lm(y ~ x3, data = d))
}

analyze_block_68 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_69 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_70 <- function(d) {
  summary(lm(y ~ x1 + x3, data = d))
}

analyze_block_71 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_72 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_73 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_74 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_75 <- function(d) {
  plot(d$x1, d$x2)
}

analyze_block_76 <- function(d) {
  plot(d$x1, d$x3)
}

analyze_block_77 <- function(d) {
  plot(d$x2, d$x3)
}

analyze_block_78 <- function(d) {
  aggregate(y ~ g, data = d, mean)
}

analyze_block_79 <- function(d) {
  aggregate(y ~ g, data = d, sd)
}

analyze_block_80 <- function(d) {
  summary(lm(y ~ x1, data = d))
}

# ---- Modified functions to address the prompt ----

analyze_block_81 <- function(d) {
  # Calculate the mean of y grouped by g
  aggregate(y ~ g, data = d, mean)
}

analyze_block_82 <- function(d) {
  # Standardize x1
  d$x1_std <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(d$x1_std)
}

analyze_block_83 <- function(d) {
  # Count the number of observations where x1 is greater than 1
  sum(d$x1 > 1)
}

analyze_block_84 <- function(d) {
  # Calculate the correlation between x2 and y
  cor(d$x2, d$y)
}

analyze_block_85 <- function(d) {
  # Fit a linear model and print the summary
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_86 <- function(d) {
  # Calculate the number of observations where x1 > 1
  sum(d$x1 > 1)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Run the analysis blocks
res1 <- analyze_block_1(d)
print("Block 1:")
print(res1)

res2 <- analyze_block_2(d)
print("Block 2:")
print(res2)

res3 <- analyze_block_3(d)
print("Block 3:")
print(res3)

res4 <- analyze_block_4(d)
print("Block 4:")
print(res4)

res5 <- analyze_block_5(d)
print("Block 5:")
print(res5)

res6 <- analyze_block_6(d)
print("Block 6:")
print(res6)

res7 <- analyze_block_7(d)
print("Block 7:")
print(res7)

res8 <- analyze_block_8(d)
print("Block 8:")
print(res8)

res9 <- analyze_block_9(d)
print("Block 9:")
print(res9)

res10 <- analyze_block_10(d)
print("Block 10:")
print(res10)

res11 <- analyze_block_11(d)
print("Block 11:")
print(res11)

res12 <- analyze_block_12(d)
print("Block 12:")
print(res12)

res13 <- analyze_block_13(d)
print("Block 13:")
print(res13)

res14 <- analyze_block_14(d)
print("Block 14:")
print(res14)

res15 <- analyze_block_15(d)
print("Block 15:")
print(res15)

res16 <- analyze_block_16(d)
print("Block 16:")
print(res16)

res17 <- analyze_block_17(d)
print("Block 17:")
print(res17)

res18 <- analyze_block_18(d)
print("Block 18:")
print(res18)

res19 <- analyze_block_19(d)
print("Block 19:")
print(res19)

res20 <- analyze_block_20(d)
print("Block 20:")
print(res20)

res21 <- analyze_block_21(d)
print("Block 21:")
print(res21)

res22 <- analyze_block_22(d)
print("Block 22:")
print(res22)

res23 <- analyze_block_23(d)
print("Block 23:")
print(res23)

res24 <- analyze_block_24(d)
print("Block 24:")
print(res24)

res25 <- analyze_block_25(d)
print("Block 25:")
print(res25)

res26 <- analyze_block_26(d)
print("Block 26:")
print(res26)

res27 <- analyze_block_27(d)
print("Block 27:")
print(res27)

res28 <- analyze_block_28(d)
print("Block 28:")
print(res28)

res29 <- analyze_block_29(d)
print("Block 29:")
print(res29)

res30 <- analyze_block_30(d)
print("Block 30:")
print(res30)

res31 <- analyze_block_31(d)
print("Block 31:")
print(res31)

res32 <- analyze_block_32(d)
print("Block 32:")
print(res32)

res33 <- analyze_block_33(d)
print("Block 33:")
print(res33)

res34 <- analyze_block_34(d)
print("Block 34:")
print(res34)

res35 <- analyze_block_35(d)
print("Block 35:")
print(res35)

res36 <- analyze_block_36(d)
print("Block 36:")
print(res36)

res37 <- analyze_block_37(d)
print("Block 37:")
print(res37)

res38 <- analyze_block_38(d)
print("Block 38:")
print(res38)

res39 <- analyze_block_39(d)
print("Block 39:")
print(res39)

res40 <- analyze_block_40(d)
print("Block 40:")
print(res40)

res41 <- analyze_block_41(d)
print("Block 41:")
print(res41)

res42 <- analyze_block_42(d)
print("Block 42:")
print(res42)

res43 <- analyze_block_43(d)
print("Block 43:")
print(res43)

res44 <- analyze_block_44(d)
print("Block 44:")
print(res44)

res45 <- analyze_block_45(d)
print("Block 45:")
print(res45)

res46 <- analyze_block_46(d)
print("Block 46:")
print(res46)

res47 <- analyze_block_47(d)
print("Block 47:")
print(res47)

res48 <- analyze_block_48(d)
print("Block 48:")
print(res48)

res49 <- analyze_block_49(d)
print("Block 49:")
print(res49)

res50 <- analyze_block_50(d)
print("Block 50:")
print(res50)

res51 <- analyze_block_51(d)
print("Block 51:")
print(res51)

res52 <- analyze_block_52(d)
print("Block 52:")
print(res52)

res53 <- analyze_block_53(d)
print("Block 53:")
print(res53)

res54 <- analyze_block_54(d)
print("Block 54:")
print(res54)

res55 <- analyze_block_55(d)
print("Block 55:")
print(res55)

res56 <- analyze_block_56(d)
print("Block 56:")
print(res56)

res57 <- analyze_block_57(d)
print("Block 57:")
print(res57)

res58 <- analyze_block_58(d)
print("Block 58:")
print(res58)

res59 <- analyze_block_59(d)
print("Block 59:")
print(res59)

res60 <- analyze_block_60(d)
print("Block 60:")
print(res60)

res61 <- analyze_block_61(d)
print("Block 61:")
print(res61)

res62 <- analyze_block_62(d)
print("Block 62:")
print(res62)

res63 <- analyze_block_63(d)
print("Block 63:")
print(res63)

res64 <- analyze_block_64(d)
print("Block 64:")
print(res64)

res65 <- analyze_block_65(d)
print("Block 65:")
print(res65)

res66 <- analyze_block_66(d)
print("Block 66:")
print(res66)

res67 <- analyze_block_67(d)
print("Block 67:")
print(res67)

res68 <- analyze_block_68(d)
print("Block 68:")
print(res68)

res69 <- analyze_block_69(d)
print("Block 69:")
print(res69)

res70 <- analyze_block_70(d)
print("Block 70:")
print(res70)

res71 <- analyze_block_71(d)
print("Block 71:")
print(res71)

res72 <- analyze_block_72(d)
print("Block 72:")
print(res72)

res73 <- analyze_block_73(d)
print("Block 73:")
print(res73)

res74 <- analyze_block_74(d)
print("Block 74:")
print(res74)

res75 <- analyze_block_75(d)
print("Block 75:")
print(res75)

res76 <- analyze_block_76(d)
print("Block 76:")
print(res76)

res77 <- analyze_block_77(d)
print("Block 77:")
print(res77)

res78 <- analyze_block_78(d)
print("Block 78:")
print(res78)

res79 <- analyze_block_79(d)
print("Block 79:")
print(res79)

res80 <- analyze_block_80(d)
print("Block 80:")
print(res80)

res81 <- analyze_block_81(d)
print("Block 81:")
print(res81)

res82 <- analyze_block_82(d)
print("Block 82:")
print(res82)

res83 <- analyze_block_83(d)
print("Block 83:")
print(res83)

res84 <- analyze_block_84(d)
print("Block 84:")
print(res84)

res85 <- analyze_block_85(d)
print("Block 85:")
print(res85)

res86 <- analyze_block_86(d)
print("Block 86:")
print(res86)
