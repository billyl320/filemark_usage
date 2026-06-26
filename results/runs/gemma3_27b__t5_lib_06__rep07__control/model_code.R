# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 - 1*x3 + rnorm(n, 0, 1)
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
  cor(d$x2, d$y)
}

analyze_block_5 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_6 <- function(d) {
  table(d$g)
}

analyze_block_7 <- function(d) {
  aggregate(y ~ g, data = d, mean)
}

analyze_block_8 <- function(d) {
  aggregate(y ~ g, data = d, sd)
}

analyze_block_9 <- function(d) {
  lm(y ~ x1, data = d)
}

analyze_block_10 <- function(d) {
  lm(y ~ x2, data = d)
}

analyze_block_11 <- function(d) {
  lm(y ~ x3, data = d)
}

analyze_block_12 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_13 <- function(d) {
  lm(y ~ x1 + x3, data = d)
}

analyze_block_14 <- function(d) {
  lm(y ~ x2 + x3, data = d)
}

analyze_block_15 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_16 <- function(d) {
  lm(y ~ x1 * x2, data = d)
}

analyze_block_17 <- function(d) {
  lm(y ~ x1 * x3, data = d)
}

analyze_block_18 <- function(d) {
  lm(y ~ x2 * x3, data = d)
}

analyze_block_19 <- function(d) {
  lm(y ~ x1 + x2 + x3 + x1*x2 + x1*x3 + x2*x3, data = d)
}

analyze_block_20 <- function(d) {
  summary(lm(y ~ g, data = d))
}

analyze_block_21 <- function(d) {
  summary(lm(y ~ g + x1, data = d))
}

analyze_block_22 <- function(d) {
  summary(lm(y ~ g + x2, data = d))
}

analyze_block_23 <- function(d) {
  summary(lm(y ~ g + x3, data = d))
}

analyze_block_24 <- function(d) {
  summary(lm(y ~ g + x1 + x2, data = d))
}

analyze_block_25 <- function(d) {
  summary(lm(y ~ g + x1 + x3, data = d))
}

analyze_block_26 <- function(d) {
  summary(lm(y ~ g + x2 + x3, data = d))
}

analyze_block_27 <- function(d) {
  summary(lm(y ~ g + x1 + x2 + x3, data = d))
}

analyze_block_28 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_29 <- function(d) {
  # Compute group means of y by g
  aggregate(y ~ g, data = d, mean)
}

analyze_block_30 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_31 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_32 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_33 <- function(d) {
  # Compute group means of y by g
  aggregate(y ~ g, data = d, mean)
}

analyze_block_34 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_35 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_36 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_37 <- function(d) {
  # Compute group means of y by g
  aggregate(y ~ g, data = d, mean)
}

analyze_block_38 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_39 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_40 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_41 <- function(d) {
  # Compute group means of y by g
  aggregate(y ~ g, data = d, mean)
}

analyze_block_42 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_43 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_44 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_45 <- function(d) {
  # Compute group means of y by g
  aggregate(y ~ g, data = d, mean)
}

analyze_block_46 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_47 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_48 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_49 <- function(d) {
  # Compute group means of y by g
  aggregate(y ~ g, data = d, mean)
}

analyze_block_50 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_51 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_52 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_53 <- function(d) {
  # Compute group means of y by g
  aggregate(y ~ g, data = d, mean)
}

analyze_block_54 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_55 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

# ---- driver ----
set.seed(123)
d <- make_data()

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
