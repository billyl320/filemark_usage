# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + 0.5*x2 + rnorm(n, sd = 0.5)
  x3[sample(1:n, 20)] <- NA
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
  hist(d$x1, breaks = 10)
}

analyze_block_5 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)
}

analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_8 <- function(d) {
  m <- lm(y ~ x1 + x2)
  confint(m)
}

analyze_block_9 <- function(d) {
  plot(m$fitted.values, m$residuals)
}

analyze_block_10 <- function(d) {
  qqnorm(m$residuals)
  qqline(m$residuals)
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2)
  anova(m)
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2)
  rsq <- summary(m)$r.squared
  rsq
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2)
  coef(m)
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2)
  predict(m, newdata = data.frame(x1 = 1, x2 = 1))
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2)
  predict(m, newdata = data.frame(x1 = 0, x2 = 0))
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(d$x1, d$y, main = "Scatter plot with regression line")
  abline(m, col = "red")
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(m)
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2)
  summary(m)$coefficients[, 2]
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2)
  summary(m)$coefficients[, 3]
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2)
  summary(m)$residuals
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(d$x1, d$residuals)
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(d$x2, d$residuals)
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(m$fitted.values, d$residuals)
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2)
  qqnorm(d$residuals)
  qqline(d$residuals)
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2)
  hist(d$residuals)
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2)
  shapiro.test(d$residuals)
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2)
  dwtest(m$residuals)
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(m$fitted.values, m$residuals, main = "Residuals vs Fitted")
  abline(h = 0, col = "red")
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(d$x1, d$x2, main = "Scatter plot of x1 and x2")
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(d$x1, m$residuals, main = "Residuals vs x1")
  abline(h = 0, col = "red")
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(d$x2, m$residuals, main = "Residuals vs x2")
  abline(h = 0, col = "red")
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(m$fitted.values, m$residuals, main = "Residuals vs Fitted")
  abline(h = 0, col = "red")
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2)
  qqnorm(m$residuals)
  qqline(m$residuals)
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2)
  hist(m$residuals)
}

analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)
  cnt
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2)
  summary(m)$adj.r.squared
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2)
  summary(m)$fstatistic
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(m, which = 1)
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(m, which = 2)
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(m, which = 3)
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(m, which = 4)
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(m, which = 5)
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(m, which = 6)
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(m, which = 1, main = "Residuals vs Leverage")
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(m, which = 2, main = "Normal Q-Q")
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(m, which = 3, main = "Scale-Location")
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(m, which = 4, main = "Residuals vs Leverage")
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(m, which = 5, main = "Cook's Distance")
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2)
  plot(m, which = 6, main = "DFITS")
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2)
  gm <- lm(y ~ x1)
  anova(m, gm)
}

# ---- main ----
set.seed(123)
d <- make_data()

# ---- apply functions ----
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
