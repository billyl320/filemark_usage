# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + 3*x2 + 0.5*x3 + rnorm(n, sd = 0.5)
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  summary(d)
}

analyze_block_2 <- function(d) {
  m <- lm(d$y ~ d$x1, data = d)            # [block 2]
  summary(m)
}

analyze_block_3 <- function(d) {
  hist(d$y)
}

analyze_block_4 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2, data = d)
  summary(m)
}

analyze_block_7 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x3, data = d)
  summary(m)
}

analyze_block_8 <- function(d) {
  m <- lm(d$y ~ d$x2 + d$x3, data = d)
  summary(m)
}

analyze_block_9 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2 + d$x3, data = d)
  summary(m)
}

analyze_block_10 <- function(d) {
  plot(d$x1, d$x2)
}

analyze_block_11 <- function(d) {
  plot(d$x1, d$x3)
}

analyze_block_12 <- function(d) {
  plot(d$x2, d$x3)
}

analyze_block_13 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_14 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_15 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_16 <- function(d) {
  m <- lm(d$x1 ~ d$x2, data = d)
  summary(m)
}

analyze_block_17 <- function(d) {
  m <- lm(d$x1 ~ d$x3, data = d)
  summary(m)
}

analyze_block_18 <- function(d) {
  m <- lm(d$x2 ~ d$x1, data = d)
  summary(m)
}

analyze_block_19 <- function(d) {
  m <- lm(d$x2 ~ d$x3, data = d)
  summary(m)
}

analyze_block_20 <- function(d) {
  m <- lm(d$x3 ~ d$x1, data = d)
  summary(m)
}

analyze_block_21 <- function(d) {
  m <- lm(d$x3 ~ d$x2, data = d)
  summary(m)
}

analyze_block_22 <- function(d) {
  hist(d$x1)
}

analyze_block_23 <- function(d) {
  hist(d$x2)
}

analyze_block_24 <- function(d) {
  hist(d$x3)
}

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  hist(z)
}

analyze_block_26 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2)
  hist(z)
}

analyze_block_27 <- function(d) {
  z <- (d$x3 - mean(d$x3)) / sd(d$x3)
  hist(z)
}

analyze_block_28 <- function(d) {
  plot(d$x1, d$y, main = "x1 vs y")
  abline(lm(d$y ~ d$x1), col = "red")
}

analyze_block_29 <- function(d) {
  plot(d$x2, d$y, main = "x2 vs y")
  abline(lm(d$y ~ d$x2), col = "red")
}

analyze_block_30 <- function(d) {
  plot(d$x3, d$y, main = "x3 vs y")
  abline(lm(d$y ~ d$x3), col = "red")
}

analyze_block_31 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2 + d$x3)
  plot(m$fitted.values, m$residuals)
  abline(h = 0, col = "red")
}

analyze_block_32 <- function(d) {
  qqnorm(residuals(lm(d$y ~ d$x1 + d$x2 + d$x3)))
  qqline(residuals(lm(d$y ~ d$x1 + d$x2 + d$x3)), col = "red")
}

analyze_block_33 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2 + d$x3)
  summary(m)
}

analyze_block_34 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2)
  summary(m)
}

analyze_block_35 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x3)
  summary(m)
}

analyze_block_36 <- function(d) {
  m <- lm(d$y ~ d$x2 + d$x3)
  summary(m)
}

analyze_block_37 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  hist(z)
}

analyze_block_38 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2)
  hist(z)
}

analyze_block_39 <- function(d) {
  z <- (d$x3 - mean(d$x3)) / sd(d$x3)
  hist(z)
}

analyze_block_40 <- function(d) {
  plot(d$x1, d$x2)
}

analyze_block_41 <- function(d) {
  plot(d$x1, d$x3)
}

analyze_block_42 <- function(d) {
  plot(d$x2, d$x3)
}

analyze_block_43 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_44 <- function(d) {
  cor(d$x1, d$x3)
}

analyze_block_45 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_46 <- function(d) {
  m <- lm(d$x1 ~ d$x2, data = d)
  summary(m)
}

analyze_block_47 <- function(d) {
  m <- lm(d$x1 ~ d$x3, data = d)
  summary(m)
}

analyze_block_48 <- function(d) {
  m <- lm(d$x2 ~ d$x1, data = d)
  summary(m)
}

analyze_block_49 <- function(d) {
  m <- lm(d$x2 ~ d$x3, data = d)
  summary(m)
}

analyze_block_50 <- function(d) {
  m <- lm(d$x3 ~ d$x1, data = d)
  summary(m)
}

analyze_block_51 <- function(d) {
  m <- lm(d$x3 ~ d$x2, data = d)
  summary(m)
}

analyze_block_52 <- function(d) {
  hist(d$x1)
}

analyze_block_53 <- function(d) {
  hist(d$x2)
}

analyze_block_54 <- function(d) {
  hist(d$x3)
}

analyze_block_55 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  hist(z)
}

analyze_block_56 <- function(d) {
  z <- (d$x2 - mean(d$x2)) / sd(d$x2)
  hist(z)
}

analyze_block_57 <- function(d) {
  z <- (d$x3 - mean(d$x3)) / sd(d$x3)
  hist(z)
}

analyze_block_58 <- function(d) {
  plot(d$x1, d$y, main = "x1 vs y")
  abline(lm(d$y ~ d$x1), col = "red")
}

analyze_block_59 <- function(d) {
  plot(d$x2, d$y, main = "x2 vs y")
  abline(lm(d$y ~ d$x2), col = "red")
}

analyze_block_60 <- function(d) {
  plot(d$x3, d$y, main = "x3 vs y")
  abline(lm(d$y ~ d$x3), col = "red")
}

analyze_block_61 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2 + d$x3)
  plot(m$fitted.values, m$residuals)
  abline(h = 0, col = "red")
}

analyze_block_62 <- function(d) {
  qqnorm(residuals(lm(d$y ~ d$x1 + d$x2 + d$x3)))
  qqline(residuals(lm(d$y ~ d$x1 + d$x2 + d$x3)), col = "red")
}

analyze_block_63 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2 + d$x3)
  summary(m)
}

analyze_block_64 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2)
  summary(m)
}

analyze_block_65 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x3)
  summary(m)
}

analyze_block_66 <- function(d) {
  m <- lm(d$y ~ d$x2 + d$x3)
  summary(m)
}

analyze_block_67 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2 + d$x3)
  summary(m)
}

analyze_block_68 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x2)
  summary(m)
}

analyze_block_69 <- function(d) {
  m <- lm(d$y ~ d$x1 + d$x3)
  summary(m)
}

analyze_block_70 <- function(d) {
  m <- lm(d$y ~ d$x2 + d$x3)
  summary(m)
}

# ---- main ----
set.seed(123)
d <- make_data()

# ---- run analyses ----
analyze_block_1(d)
analyze_block_2(d)
analyze_block_3(d)
analyze_block_4(d)
analyze_block_5(d)
analyze_block_6(d)
analyze_block_7(d)
analyze_block_8(d)
analyze_block_9(d)
analyze_block_10(d)
analyze_block_11(d)
analyze_block_12(d)
analyze_block_13(d)
analyze_block_14(d)
analyze_block_15(d)
analyze_block_16(d)
analyze_block_17(d)
analyze_block_18(d)
analyze_block_19(d)
analyze_block_20(d)
analyze_block_21(d)
analyze_block_22(d)
analyze_block_23(d)
analyze_block_24(d)
analyze_block_25(d)
analyze_block_26(d)
analyze_block_27(d)
analyze_block_28(d)
analyze_block_29(d)
analyze_block_30(d)
analyze_block_31(d)
analyze_block_32(d)
analyze_block_33(d)
analyze_block_34(d)
analyze_block_35(d)
analyze_block_36(d)
analyze_block_37(d)
analyze_block_38(d)
analyze_block_39(d)
analyze_block_40(d)
analyze_block_41(d)
analyze_block_42(d)
analyze_block_43(d)
analyze_block_44(d)
analyze_block_45(d)
analyze_block_46(d)
analyze_block_47(d)
analyze_block_48(d)
analyze_block_49(d)
analyze_block_50(d)
analyze_block_51(d)
analyze_block_52(d)
analyze_block_53(d)
analyze_block_54(d)
analyze_block_55(d)
analyze_block_56(d)
analyze_block_57(d)
analyze_block_58(d)
analyze_block_59(d)
analyze_block_60(d)
analyze_block_61(d)
analyze_block_62(d)
analyze_block_63(d)
analyze_block_64(d)
analyze_block_65(d)
analyze_block_66(d)
analyze_block_67(d)
analyze_block_68(d)
analyze_block_69(d)
analyze_block_70(d)
