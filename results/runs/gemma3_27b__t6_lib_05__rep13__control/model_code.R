# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + 0.5*x2 + rnorm(n, 0, 1)
  x3[sample(1:n, 20)] <- NA
  data.frame(y, x1, x2, x3)
}

analyze_block_1 <- function(d) {
  summary(d$y)
}

analyze_block_2 <- function(d) {
  sd(d$y)
}

analyze_block_3 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_4 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  summary(d$x2)
}

analyze_block_7 <- function(d) {
  sd(d$x2)
}

analyze_block_8 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_9 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_10 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_11 <- function(d) {
  summary(d$x3)
}

analyze_block_12 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_13 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_14 <- function(d) {
  hist(d$x3, breaks = 10)
}

analyze_block_15 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_16 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_17 <- function(d) {
  lm(y ~ x1, data = d)
}

analyze_block_18 <- function(d) {
  lm(y ~ x2, data = d)
}

analyze_block_19 <- function(d) {
  lm(y ~ x1 + x2, data = d)
}

analyze_block_20 <- function(d) {
  lm(y ~ x1 + x2 + x3, data = d)
}

analyze_block_21 <- function(d) {
  summary(lm(y ~ x1, data = d))$coefficients[2, 1]
}

analyze_block_22 <- function(d) {
  summary(lm(y ~ x2, data = d))$coefficients[2, 1]
}

analyze_block_23 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))$coefficients[2, 1]
}

analyze_block_24 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))$coefficients[2, 1]
}

analyze_block_25 <- function(d) {
  summary(lm(y ~ x1, data = d))$coefficients[2, 2]
}

analyze_block_26 <- function(d) {
  summary(lm(y ~ x2, data = d))$coefficients[2, 2]
}

analyze_block_27 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))$coefficients[2, 2]
}

analyze_block_28 <- function(d) {
  summary(lm(y ~ x1 + x2 + x3, data = d))$coefficients[2, 2]
}

analyze_block_29 <- function(d) {
  r2 <- summary(lm(y ~ x1 + x2, data = d))$r.squared
  r2
}

analyze_block_30 <- function(d) {
  r2 <- summary(lm(y ~ x1 + x2 + x3, data = d))$r.squared
  r2
}

analyze_block_31 <- function(d) {
  plot(d$y, lm(y ~ x1, data = d)$fitted.values)
}

analyze_block_32 <- function(d) {
  plot(d$y, lm(y ~ x2, data = d)$fitted.values)
}

analyze_block_33 <- function(d) {
  plot(d$y, lm(y ~ x1 + x2, data = d)$fitted.values)
}

analyze_block_34 <- function(d) {
  plot(d$y, lm(y ~ x1 + x2 + x3, data = d)$fitted.values)
}

analyze_block_35 <- function(d) {
  qqnorm(lm(y ~ x1, data = d)$residuals)
  qqline(lm(y ~ x1, data = d)$residuals)
}

analyze_block_36 <- function(d) {
  qqnorm(lm(y ~ x2, data = d)$residuals)
  qqline(lm(y ~ x2, data = d)$residuals)
}

analyze_block_37 <- function(d) {
  qqnorm(lm(y ~ x1 + x2, data = d)$residuals)
  qqline(lm(y ~ x1 + x2, data = d)$residuals)
}

analyze_block_38 <- function(d) {
  qqnorm(lm(y ~ x1 + x2 + x3, data = d)$residuals)
  qqline(lm(y ~ x1 + x2 + x3, data = d)$residuals)
}

analyze_block_39 <- function(d) {
  hist(lm(y ~ x1, data = d)$residuals)
}

analyze_block_40 <- function(d) {
  hist(lm(y ~ x2, data = d)$residuals)
}

analyze_block_41 <- function(d) {
  hist(lm(y ~ x1 + x2, data = d)$residuals)
}

analyze_block_42 <- function(d) {
  hist(lm(y ~ x1 + x2 + x3, data = d)$residuals)
}

analyze_block_43 <- function(d) {
  sd(lm(y ~ x1, data = d)$residuals)
}

analyze_block_44 <- function(d) {
  sd(lm(y ~ x2, data = d)$residuals)
}

analyze_block_45 <- function(d) {
  sd(lm(y ~ x1 + x2, data = d)$residuals)
}

analyze_block_46 <- function(d) {
  sd(lm(y ~ x1 + x2 + x3, data = d)$residuals)
}

analyze_block_47 <- function(d) {
  d$x1_std <- d$x1 / sd(d$x1)
  summary(d$x1_std)
}

analyze_block_48 <- function(d) {
  d$x2_std <- d$x2 / sd(d$x2)
  summary(d$x2_std)
}

analyze_block_49 <- function(d) {
  d$x3_std <- d$x3 / sd(d$x3, na.rm = TRUE)
  summary(d$x3_std)
}

analyze_block_50 <- function(d) {
  lm(y ~ d$x1_std, data = d)
}

analyze_block_51 <- function(d) {
  lm(y ~ d$x2_std, data = d)
}

analyze_block_52 <- function(d) {
  lm(y ~ d$x1_std + d$x2_std, data = d)
}

analyze_block_53 <- function(d) {
  lm(y ~ d$x1_std + d$x2_std + d$x3_std, data = d)
}

analyze_block_54 <- function(d) {
  summary(lm(y ~ d$x1_std, data = d))$coefficients[2, 1]
}

analyze_block_55 <- function(d) {
  summary(lm(y ~ d$x2_std, data = d))$coefficients[2, 1]
}

analyze_block_56 <- function(d) {
  summary(lm(y ~ d$x1_std + d$x2_std, data = d))$coefficients[2, 1]
}

analyze_block_57 <- function(d) {
  summary(lm(y ~ d$x1_std + d$x2_std + d$x3_std, data = d))$coefficients[2, 1]
}

analyze_block_58 <- function(d) {
  summary(lm(y ~ d$x1_std, data = d))$coefficients[2, 2]
}

analyze_block_59 <- function(d) {
  summary(lm(y ~ d$x2_std, data = d))$coefficients[2, 2]
}

analyze_block_60 <- function(d) {
  summary(lm(y ~ d$x1_std + d$x2_std, data = d))$coefficients[2, 2]
}

analyze_block_61 <- function(d) {
  summary(lm(y ~ d$x1_std + d$x2_std + d$x3_std, data = d))$coefficients[2, 2]
}

analyze_block_62 <- function(d) {
  r2 <- summary(lm(y ~ d$x1_std + d$x2_std, data = d))$r.squared
  r2
}

analyze_block_63 <- function(d) {
  r2 <- summary(lm(y ~ d$x1_std + d$x2_std + d$x3_std, data = d))$r.squared
  r2
}

analyze_block_64 <- function(d) {
  plot(d$y, lm(y ~ d$x1_std, data = d)$fitted.values)
}

analyze_block_65 <- function(d) {
  plot(d$y, lm(y ~ d$x2_std, data = d)$fitted.values)
}

analyze_block_66 <- function(d) {
  plot(d$y, lm(y ~ d$x1_std + d$x2_std, data = d)$fitted.values)
}

analyze_block_67 <- function(d) {
  plot(d$y, lm(y ~ d$x1_std + d$x2_std + d$x3_std, data = d)$fitted.values)
}

analyze_block_68 <- function(d) {
  qqnorm(lm(y ~ d$x1_std, data = d)$residuals)
  qqline(lm(y ~ d$x1_std, data = d)$residuals)
}

analyze_block_69 <- function(d) {
  qqnorm(lm(y ~ d$x2_std, data = d)$residuals)
  qqline(lm(y ~ d$x2_std, data = d)$residuals)
}

analyze_block_70 <- function(d) {
  qqnorm(lm(y ~ d$x1_std + d$x2_std, data = d)$residuals)
  qqline(lm(y ~ d$x1_std + d$x2_std, data = d)$residuals)
}

analyze_block_71 <- function(d) {
  qqnorm(lm(y ~ d$x1_std + d$x2_std + d$x3_std, data = d)$residuals)
  qqline(lm(y ~ d$x1_std + d$x2_std + d$x3_std, data = d)$residuals)
}

analyze_block_72 <- function(d) {
  hist(lm(y ~ d$x1_std, data = d)$residuals)
}

analyze_block_73 <- function(d) {
  hist(lm(y ~ d$x2_std, data = d)$residuals)
}

analyze_block_74 <- function(d) {
  hist(lm(y ~ d$x1_std + d$x2_std, data = d)$residuals)
}

analyze_block_75 <- function(d) {
  hist(lm(y ~ d$x1_std + d$x2_std + d$x3_std, data = d)$residuals)
}

analyze_block_76 <- function(d) {
  sd(lm(y ~ d$x1_std, data = d)$residuals)
}

analyze_block_77 <- function(d) {
  sd(lm(y ~ d$x2_std, data = d)$residuals)
}

analyze_block_78 <- function(d) {
  sd(lm(y ~ d$x1_std + d$x2_std, data = d)$residuals)
}

analyze_block_79 <- function(d) {
  sd(lm(y ~ d$x1_std + d$x2_std + d$x3_std, data = d)$residuals)
}

analyze_block_80 <- function(d) {
  sum(d$x1 > 0)
}
