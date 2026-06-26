# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + 0.5*x2 + x3 + rnorm(n, sd = 0.5)
  d <- data.frame(x1, x2, x3, y)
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
  m <- lm(y ~ x1, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_7 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_8 <- function(d) {
  m <- lm(y ~ x3, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_9 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[4, 1]
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$r.squared
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)$r.squared
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x3, data = d)
  summary(m)$r.squared
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  summary(m)$r.squared
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  summary(m)$r.squared
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$r.squared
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
  plot(d$x1, d$y)
}

analyze_block_26 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_27 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_28 <- function(d) {
  qqnorm(d$y)
  qqline(d$y)
}

analyze_block_29 <- function(d) {
  cnt <- sum(d$x1 > 1)
  cnt
}

analyze_block_30 <- function(d) {
  cnt <- sum(d$x2 > 1)
  cnt
}

analyze_block_31 <- function(d) {
  cnt <- sum(d$x3 > 1)
  cnt
}

analyze_block_32 <- function(d) {
  gm <- tapply(d$y, d$x1, mean)
  gm
}

analyze_block_33 <- function(d) {
  gm <- tapply(d$y, d$x2, mean)
  gm
}

analyze_block_34 <- function(d) {
  gm <- tapply(d$y, d$x3, mean)
  gm
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$residuals[1]
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$residuals[length(m$residuals)]
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)$residuals[1]
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)$residuals[length(m$residuals)]
}

analyze_block_39 <- function(d) {
  cnt <- sum(d$x1 > 1)
  cnt
}

analyze_block_40 <- function(d) {
  cnt <- sum(d$x2 > 1)
  cnt
}

analyze_block_41 <- function(d) {
  cnt <- sum(d$x3 > 1)
  cnt
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$residuals[1]
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$residuals[length(m$residuals)]
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  summary(m)$residuals[1]
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  summary(m)$residuals[length(m$residuals)]
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  summary(m)$residuals[1]
}

analyze_block_47 <- function(d) {
  gm <- tapply(d$y, d$x1, mean)
  gm
}

analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$x2, mean)
  gm
}

analyze_block_49 <- function(d) {
  gm <- tapply(d$y, d$x3, mean)
  gm
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$residuals[1]
}

analyze_block_51 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$residuals[length(m$residuals)]
}

analyze_block_52 <- function(d) {
  mu <- mean(d$x1, na.rm = TRUE)
  mu
}

analyze_block_53 <- function(d) {
  mu <- mean(d$x2, na.rm = TRUE)
  mu
}

analyze_block_54 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
  mu
}

analyze_block_55 <- function(d) {
  sd(d$x1)
}

analyze_block_56 <- function(d) {
  sd(d$x2)
}

analyze_block_57 <- function(d) {
  sd(d$x3)
}

analyze_block_58 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[1, 1]
}

analyze_block_59 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_60 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[3, 1]
}

# ---- main ----
d <- make_data()

# Print results for each block
print(analyze_block_1(d))
print(analyze_block_2(d))
print(analyze_block_3(d))
print(analyze_block_4(d))
print(analyze_block_5(d))
print(analyze_block_6(d))
print(analyze_block_7(d))
print(analyze_block_8(d))
print(analyze_block_9(d))
print(analyze_block_10(d))
print(analyze_block_11(d))
print(analyze_block_12(d))
print(analyze_block_13(d))
print(analyze_block_14(d))
print(analyze_block_15(d))
print(analyze_block_16(d))
print(analyze_block_17(d))
print(analyze_block_18(d))
print(analyze_block_19(d))
print(analyze_block_20(d))
print(analyze_block_21(d))
analyze_block_22(d)
analyze_block_23(d)
analyze_block_24(d)
analyze_block_25(d)
analyze_block_26(d)
analyze_block_27(d)
analyze_block_28(d)
print(analyze_block_29(d))
print(analyze_block_30(d))
print(analyze_block_31(d))
print(analyze_block_32(d))
print(analyze_block_33(d))
print(analyze_block_34(d))
print(analyze_block_35(d))
print(analyze_block_36(d))
print(analyze_block_37(d))
print(analyze_block_38(d))
print(analyze_block_39(d))
print(analyze_block_40(d))
print(analyze_block_41(d))
print(analyze_block_42(d))
print(analyze_block_43(d))
print(analyze_block_44(d))
print(analyze_block_45(d))
print(analyze_block_46(d))
print(analyze_block_47(d))
print(analyze_block_48(d))
print(analyze_block_49(d))
print(analyze_block_50(d))
print(analyze_block_51(d))
print(analyze_block_52(d))
print(analyze_block_53(d))
print(analyze_block_54(d))
print(analyze_block_55(d))
print(analyze_block_56(d))
print(analyze_block_57(d))
print(analyze_block_58(d))
print(analyze_block_59(d))
print(analyze_block_60(d))
