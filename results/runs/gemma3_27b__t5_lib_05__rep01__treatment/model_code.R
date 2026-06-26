# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + 3*x2 - 1.5*x3 + rnorm(n, 0, 2)
  data.frame(y, x1, x2, x3)
}

analyze_block_1 <- function(d) {
  summary(d$y)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_3 <- function(d) {
  hist(d$x1, breaks = 20)
}

analyze_block_4 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  boxplot(d$y ~ d$x1)
}

analyze_block_7 <- function(d) {
  mean(d$x2, na.rm = TRUE)
}

analyze_block_8 <- function(d) {
  sd(d$x2, na.rm = TRUE)
}

analyze_block_9 <- function(d) {
  quantile(d$y, probs = c(0.25, 0.5, 0.75))
}

analyze_block_10 <- function(d) {
  table(is.na(d$x3))
}

analyze_block_11 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_12 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_13 <- function(d) {
  plot(d$x1, d$x2)
}

analyze_block_14 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m$fitted.values, m$residuals)
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  abline(h = 0, col = "red")
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  confint(m)
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  anova(m)
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  coef(m)
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = data.frame(x1 = 1, x2 = 1))
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  residuals(m)
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m$residuals)
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  qqnorm(m$residuals)
  qqline(m$residuals)
}

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd(z)
}

analyze_block_26 <- function(d) {
  hist(d$x1)
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_28 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_29 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_30 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd(z)
}

analyze_block_31 <- function(d) {
  hist(d$x1)
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_33 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_34 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_35 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd(z)
}

analyze_block_36 <- function(d) {
  hist(d$x1)
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_38 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_39 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_40 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd(z)
}

analyze_block_41 <- function(d) {
  hist(d$x1)
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_43 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_44 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_45 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd(z)
}

analyze_block_46 <- function(d) {
  hist(d$x1)
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd(z)
}

analyze_block_51 <- function(d) {
  hist(d$x1)
}

analyze_block_52 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_53 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_54 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_55 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  sd(z)
}

# ---- main ----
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
