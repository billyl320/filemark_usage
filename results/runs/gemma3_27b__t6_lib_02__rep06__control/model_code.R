# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x4 <- sample(c("A", "B", "C"), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 + rnorm(n, 0, 1)
  
  # Introduce some missing values
  y[sample(1:n, 10)] <- NA
  
  data.frame(y = y, x1 = x1, x2 = x2, x3 = x3, x4 = x4)
}

analyze_block_1 <- function(d) {
  summary(d$y)
}

analyze_block_2 <- function(d) {
  sd(d$y, na.rm = TRUE)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$y, use = "complete.obs")
}

analyze_block_4 <- function(d) {
  table(d$x4)
}

analyze_block_5 <- function(d) {
  mean(d$x1[d$x4 == "A"])
}

analyze_block_6 <- function(d) {
  summary(d$x2)
}

analyze_block_7 <- function(d) {
  sd(d$x2, na.rm = TRUE)
}

analyze_block_8 <- function(d) {
  cor(d$x2, d$y, use = "complete.obs")
}

analyze_block_9 <- function(d) {
  table(d$x4)
}

analyze_block_10 <- function(d) {
  mean(d$x2[d$x4 == "B"])
}

analyze_block_11 <- function(d) {
  summary(d$x3)
}

analyze_block_12 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_13 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_14 <- function(d) {
  table(d$x4)
}

analyze_block_15 <- function(d) {
  mean(d$x3[d$x4 == "C"])
}

analyze_block_16 <- function(d) {
  summary(d$y)
}

analyze_block_17 <- function(d) {
  sd(d$y, na.rm = TRUE)
}

analyze_block_18 <- function(d) {
  cor(d$x1, d$y, use = "complete.obs")
}

analyze_block_19 <- function(d) {
  table(d$x4)
}

analyze_block_20 <- function(d) {
  mean(d$y[d$x4 == "A"])
}

analyze_block_21 <- function(d) {
  summary(d$x1)
}

analyze_block_22 <- function(d) {
  sd(d$x1, na.rm = TRUE)
}

analyze_block_23 <- function(d) {
  cor(d$x1, d$x2, use = "complete.obs")
}

analyze_block_24 <- function(d) {
  table(d$x4)
}

analyze_block_25 <- function(d) {
  mean(d$x1[d$x4 == "B"])
}

analyze_block_26 <- function(d) {
  summary(d$x2)
}

analyze_block_27 <- function(d) {
  sd(d$x2, na.rm = TRUE)
}

analyze_block_28 <- function(d) {
  cor(d$x2, d$x3, use = "complete.obs")
}

analyze_block_29 <- function(d) {
  table(d$x4)
}

analyze_block_30 <- function(d) {
  mean(d$x2[d$x4 == "C"])
}

analyze_block_31 <- function(d) {
  summary(d$x3)
}

analyze_block_32 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_33 <- function(d) {
  cor(d$x3, d$x1, use = "complete.obs")
}

analyze_block_34 <- function(d) {
  table(d$x4)
}

analyze_block_35 <- function(d) {
  mean(d$x3[d$x4 == "A"])
}

analyze_block_36 <- function(d) {
  summary(d$y)
}

analyze_block_37 <- function(d) {
  sd(d$y, na.rm = TRUE)
}

analyze_block_38 <- function(d) {
  cor(d$x1, d$y, use = "complete.obs")
}

analyze_block_39 <- function(d) {
  table(d$x4)
}

analyze_block_40 <- function(d) {
  mean(d$y[d$x4 == "B"])
}

analyze_block_41 <- function(d) {
  summary(d$x1)
}

analyze_block_42 <- function(d) {
  sd(d$x1, na.rm = TRUE)
}

analyze_block_43 <- function(d) {
  cor(d$x1, d$x2, use = "complete.obs")
}

analyze_block_44 <- function(d) {
  table(d$x4)
}

analyze_block_45 <- function(d) {
  mean(d$x1[d$x4 == "C"])
}

analyze_block_46 <- function(d) {
  summary(d$x2)
}

analyze_block_47 <- function(d) {
  sd(d$x2, na.rm = TRUE)
}

analyze_block_48 <- function(d) {
  cor(d$x2, d$x3, use = "complete.obs")
}

analyze_block_49 <- function(d) {
  table(d$x4)
}

analyze_block_50 <- function(d) {
  mean(d$x2[d$x4 == "A"])
}

analyze_block_51 <- function(d) {
  summary(d$x3)
}

analyze_block_52 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_53 <- function(d) {
  cor(d$x3, d$x1, use = "complete.obs")
}

analyze_block_54 <- function(d) {
  table(d$x4)
}

analyze_block_55 <- function(d) {
  mean(d$x3[d$x4 == "B"])
}

analyze_block_56 <- function(d) {
  summary(d$y)
}

analyze_block_57 <- function(d) {
  sd(d$y, na.rm = TRUE)
}

analyze_block_58 <- function(d) {
  cor(d$x1, d$y, use = "complete.obs")
}

analyze_block_59 <- function(d) {
  table(d$x4)
}

analyze_block_60 <- function(d) {
  mean(d$y[d$x4 == "C"])
}

analyze_block_61 <- function(d) {
  summary(d$x1)
}

analyze_block_62 <- function(d) {
  sd(d$x1, na.rm = TRUE)
}

analyze_block_63 <- function(d) {
  cor(d$x1, d$x2, use = "complete.obs")
}

analyze_block_64 <- function(d) {
  table(d$x4)
}

analyze_block_65 <- function(d) {
  mean(d$x1[d$x4 == "A"])
}

analyze_block_66 <- function(d) {
  summary(d$x2)
}

analyze_block_67 <- function(d) {
  sd(d$x2, na.rm = TRUE)
}

analyze_block_68 <- function(d) {
  cor(d$x2, d$x3, use = "complete.obs")
}

analyze_block_69 <- function(d) {
  table(d$x4)
}

analyze_block_70 <- function(d) {
  mean(d$x2[d$x4 == "B"])
}

analyze_block_71 <- function(d) {
  summary(d$x3)
}

analyze_block_72 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_73 <- function(d) {
  cor(d$x3, d$x1, use = "complete.obs")
}

analyze_block_74 <- function(d) {
  table(d$x4)
}

analyze_block_75 <- function(d) {
  mean(d$x3[d$x4 == "C"])
}

analyze_block_76 <- function(d) {
  # Count observations where x1 > 1
  sum(d$x1 > 1)
}

analyze_block_77 <- function(d) {
  # Calculate the mean of x1 for observations where x2 > 0
  mean(d$x1[d$x2 > 0], na.rm = TRUE)
}

analyze_block_78 <- function(d) {
  # Calculate the median of x3 for observations where x4 == "A"
  median(d$x3[d$x4 == "A"], na.rm = TRUE)
}

analyze_block_79 <- function(d) {
  # Calculate the standard deviation of y for observations where x1 < -1
  sd(d$y[d$x1 < -1], na.rm = TRUE)
}

analyze_block_80 <- function(d) {
  # Calculate the mean of x2 for observations where y > 0
  mean(d$x2[d$y > 0], na.rm = TRUE)
}

# ---- main ----
d <- make_data()

# Print results for each block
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
print(analyze_block_15(d))

print("Block 16:")
print(analyze_block_16(d))

print("Block 17:")
print(analyze_block_17(d))

print("Block 18:")
print(analyze_block_18(d))

print("Block 19:")
print(analyze_block_19(d))

print("Block 20:")
print(analyze_block_20(d))

print("Block 21:")
print(analyze_block_21(d))

print("Block 22:")
print(analyze_block_22(d))

print("Block 23:")
print(analyze_block_23(d))

print("Block 24:")
print(analyze_block_24(d))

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
print(analyze_block_75(d))

print("Block 76:")
print(analyze_block_76(d))

print("Block 77:")
print(analyze_block_77(d))

print("Block 78:")
print(analyze_block_78(d))

print("Block 79:")
print(analyze_block_79(d))

print("Block 80:")
print(analyze_block_80(d))
