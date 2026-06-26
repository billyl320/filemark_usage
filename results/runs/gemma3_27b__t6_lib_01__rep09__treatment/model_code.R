# ---- functions ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n),
    x4 = rnorm(n),
    y = 2*x1 + x2 - 0.5*x3 + rnorm(n, sd = 0.5)
  )
  d$x3[sample(1:n, 20)] <- NA
  return(d)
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
  cor(d$x4, d$y)
}

analyze_block_7 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_8 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_9 <- function(d) {
  d$x3_imputed <- ifelse(is.na(d$x3), mean(d$x3, na.rm = TRUE), d$x3)
  cor(d$x3_imputed, d$y)
}

analyze_block_10 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x3, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x4, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x4, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x2 + x4, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x3 + x4, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2 + x4, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x3 + x4, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x2 + x3 + x4, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 * x2, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 * x3, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 * x4, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x2 * x3, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x2 * x4, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x3 * x4, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2 + x1:x2, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x3 + x1:x3, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x4 + x1:x4, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x2 + x3 + x2:x3, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x2 + x4 + x2:x4, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x3 + x4 + x3:x4, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x1:x2:x3, data = d)
  summary(m)$coefficients[4, 1]
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2 + x4 + x1:x2:x4, data = d)
  summary(m)$coefficients[4, 1]
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x3 + x4 + x1:x3:x4, data = d)
  summary(m)$coefficients[4, 1]
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x2 + x3 + x4 + x2:x3:x4, data = d)
  summary(m)$coefficients[4, 1]
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x4 + x1:x2:x3:x4, data = d)
  summary(m)$coefficients[5, 1]
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1, data = d)
  anova(m)
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  anova(m)
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  anova(m)
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  anova(m)
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 * x2, data = d)
  anova(m)
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 * x2 + x3, data = d)
  anova(m)
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 * x2 + x3 + x4, data = d)
  anova(m)
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 * x2 + x3 * x4, data = d)
  anova(m)
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 * x2 + x3 * x4 + x1:x3, data = d)
  anova(m)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Corrected code with fixes based on feedback:
# Block 1
res1 <- analyze_block_1(d)
print("Block 1:")
print(res1)

# Block 2
res2 <- analyze_block_2(d)
print("Block 2:")
print(res2)

# Block 3
res3 <- analyze_block_3(d)
print("Block 3:")
print(res3)

# Block 4
res4 <- analyze_block_4(d)
print("Block 4:")
print(res4)

# Block 5
res5 <- analyze_block_5(d)
print("Block 5:")
print(res5)

# Block 6
res6 <- analyze_block_6(d)
print("Block 6:")
print(res6)

# Block 7
res7 <- analyze_block_7(d)
print("Block 7:")
print(res7)

# Block 8
res8 <- analyze_block_8(d)
print("Block 8:")
print(res8)

# Block 9
res9 <- analyze_block_9(d)
print("Block 9:")
print(res9)

# Block 10
res10 <- analyze_block_10(d)
print("Block 10:")
print(res10)

# Block 11
res11 <- analyze_block_11(d)
print("Block 11:")
print(res11)

# Block 12
res12 <- analyze_block_12(d)
print("Block 12:")
print(res12)

# Block 13
res13 <- analyze_block_13(d)
print("Block 13:")
print(res13)

# Block 14
res14 <- analyze_block_14(d)
print("Block 14:")
print(res14)

# Block 15
res15 <- analyze_block_15(d)
print("Block 15:")
print(res15)

# Block 16
res16 <- analyze_block_16(d)
print("Block 16:")
print(res16)

# Block 17
res17 <- analyze_block_17(d)
print("Block 17:")
print(res17)

# Block 18
res18 <- analyze_block_18(d)
print("Block 18:")
print(res18)

# Block 19
res19 <- analyze_block_19(d)
print("Block 19:")
print(res19)

# Block 20
res20 <- analyze_block_20(d)
print("Block 20:")
print(res20)

# Block 21
res21 <- analyze_block_21(d)
print("Block 21:")
print(res21)

# Block 22
res22 <- analyze_block_22(d)
print("Block 22:")
print(res22)

# Block 23
res23 <- analyze_block_23(d)
print("Block 23:")
print(res23)

# Block 24
res24 <- analyze_block_24(d)
print("Block 24:")
print(res24)

# Block 25
res25 <- analyze_block_25(d)
print("Block 25:")
print(res25)

# Block 26
res26 <- analyze_block_26(d)
print("Block 26:")
print(res26)

# Block 27
res27 <- analyze_block_27(d)
print("Block 27:")
print(res27)

# Block 28
res28 <- analyze_block_28(d)
print("Block 28:")
print(res28)

# Block 29
res29 <- analyze_block_29(d)
print("Block 29:")
print(res29)

# Block 30
res30 <- analyze_block_30(d)
print("Block 30:")
print(res30)

# Block 31
res31 <- analyze_block_31(d)
print("Block 31:")
print(res31)

# Block 32
res32 <- analyze_block_32(d)
print("Block 32:")
print(res32)

# Block 33
res33 <- analyze_block_33(d)
print("Block 33:")
print(res33)

# Block 34
res34 <- analyze_block_34(d)
print("Block 34:")
print(res34)

# Block 35
res35 <- analyze_block_35(d)
print("Block 35:")
print(res35)

# Block 36
res36 <- analyze_block_36(d)
print("Block 36:")
print(res36)

# Block 37
res37 <- analyze_block_37(d)
print("Block 37:")
print(res37)

# Block 38
res38 <- analyze_block_38(d)
print("Block 38:")
print(res38)

# Block 39
res39 <- analyze_block_39(d)
print("Block 39:")
print(res39)

# Block 40
res40 <- analyze_block_40(d)
print("Block 40:")
print(res40)

# Block 41
res41 <- analyze_block_41(d)
print("Block 41:")
print(res41)

# Block 42
res42 <- analyze_block_42(d)
print("Block 42:")
print(res42)

# Block 43
res43 <- analyze_block_43(d)
print("Block 43:")
print(res43)

# Block 44
res44 <- analyze_block_44(d)
print("Block 44:")
print(res44)

# Block 45
res45 <- analyze_block_45(d)
print("Block 45:")
print(res45)

# Block 46
res46 <- analyze_block_46(d)
print("Block 46:")
print(res46)

# Block 47
res47 <- analyze_block_47(d)
print("Block 47:")
print(res47)

# Block 48
res48 <- analyze_block_48(d)
print("Block 48:")
print(res48)

# Block 49
res49 <- analyze_block_49(d)
print("Block 49:")
print(res49)

# Block 50
res50 <- analyze_block_50(d)
print("Block 50:")
print(res50)
