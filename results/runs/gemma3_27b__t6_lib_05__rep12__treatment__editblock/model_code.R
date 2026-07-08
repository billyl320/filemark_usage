# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + x2 + 0.5*x3 + rnorm(n, sd = 0.5)
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  sd(d$x1)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_4 <- function(d) {
  hist(d$y, breaks = 10)
}

analyze_block_5 <- function(d) {
  mean(d$x3)
}

analyze_block_6 <- function(d) {
  sd(d$y)
}

analyze_block_7 <- function(d) {
  quantile(d$x1, 0.25)
}

analyze_block_8 <- function(d) {
  n <- nrow(d)
  train_idx <- sample(1:n, 0.8*n)
  train_d <- d[train_idx, ]
  test_d <- d[-train_idx, ]
  m <- lm(y ~ x1 + x2, data = train_d)
  predict(m, newdata = test_d)
}

analyze_block_9 <- function(d) {
  table(d$x1 > 0)
}

analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2 + x1:x2, data = d)
  summary(m)$coefficients[4, 1]
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  confint(m)[2, ]
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  anova(m)
}

analyze_block_15 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  mean(z)
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  residuals(m)
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(fitted(m), residuals(m))
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = d)
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[1, 1]
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[1, 2]
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[2, 2]
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[3, 2]
}

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd(z)
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(d$x1, d$y)
  abline(m)
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(d$x2, d$y)
  abline(m)
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m)
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$adj.r.squared
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[1, 1]
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[1, 2]
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[2, 2]
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[3, 2]
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$residuals[1]
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$residuals[10]
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$residuals[50]
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$residuals[100]
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m$fitted.values, m$residuals)
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  qqnorm(m$residuals)
  qqline(m$residuals)
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  hist(m$residuals)
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  shapiro.test(m$residuals)
}

analyze_block_45 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  hist(z)
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(d$x1, m$residuals)
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(d$x2, m$residuals)
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(d$x3, m$residuals)
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$fstatistic
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$df.residual
}

# ---- main ----
set.seed(123)
d <- make_data()

# ---- analyze ----
res1 <- analyze_block_1(d)
res2 <- analyze_block_2(d)
res3 <- analyze_block_3(d)
res4 <- analyze_block_4(d)
res5 <- analyze_block_5(d)
res6 <- analyze_block_6(d)
res7 <- analyze_block_7(d)
res8 <- analyze_block_8(d)
res9 <- analyze_block_9(d)
res10 <- analyze_block_10(d)
res11 <- analyze_block_11(d)
res12 <- analyze_block_12(d)
res13 <- analyze_block_13(d)
res14 <- analyze_block_14(d)
res15 <- analyze_block_15(d)
res16 <- analyze_block_16(d)
res17 <- analyze_block_17(d)
res18 <- analyze_block_18(d)
res19 <- analyze_block_19(d)
res20 <- analyze_block_20(d)
res21 <- analyze_block_21(d)
res22 <- analyze_block_22(d)
res23 <- analyze_block_23(d)
res24 <- analyze_block_24(d)
res25 <- analyze_block_25(d)
res26 <- analyze_block_26(d)
res27 <- analyze_block_27(d)
res28 <- analyze_block_28(d)
res29 <- analyze_block_29(d)
res30 <- analyze_block_30(d)
res31 <- analyze_block_31(d)
res32 <- analyze_block_32(d)
res33 <- analyze_block_33(d)
res34 <- analyze_block_34(d)
res35 <- analyze_block_35(d)
res36 <- analyze_block_36(d)
res37 <- analyze_block_37(d)
res38 <- analyze_block_38(d)
res39 <- analyze_block_39(d)
res40 <- analyze_block_40(d)
res41 <- analyze_block_41(d)
res42 <- analyze_block_42(d)
res43 <- analyze_block_43(d)
res44 <- analyze_block_44(d)
res45 <- analyze_block_45(d)
res46 <- analyze_block_46(d)
res47 <- analyze_block_47(d)
res48 <- analyze_block_48(d)
res49 <- analyze_block_49(d)
res50 <- analyze_block_50(d)

# ---- print results ----
print(res1)
print(res2)
print(res3)
print(res4)
print(res5)
print(res6)
print(res7)
print(res8)
print(res9)
print(res10)
print(res11)
print(res12)
print(res13)
print(res14)
print(res15)
print(res16)
print(res17)
print(res18)
print(res19)
print(res20)
print(res21)
print(res22)
print(res23)
print(res24)
print(res25)
print(res26)
print(res27)
print(res28)
print(res29)
print(res30)
print(res31)
print(res32)
print(res33)
print(res34)
print(res35)
print(res36)
print(res37)
print(res38)
print(res39)
print(res40)
print(res41)
print(res42)
print(res43)
print(res44)
print(res45)
print(res46)
print(res47)
print(res48)
print(res49)
print(res50)
