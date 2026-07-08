# ---- functions ----
make_data <- function() {
  n <- 100
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n),
    x4 = rnorm(n),
    y = 2 * x1 + 0.5 * x2 + rnorm(n, sd = 0.5)
  )
  d$x3[sample(1:n, 20)] <- NA
  return(d)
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
  boxplot(d$x1)
}

analyze_block_6 <- function(d) {
  mean(d$x2)
}

analyze_block_7 <- function(d) {
  sd(d$x2)
}

analyze_block_8 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_9 <- function(d) {
  hist(d$x2, breaks = 10)
}

analyze_block_10 <- function(d) {
  boxplot(d$x2)
}

analyze_block_11 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_12 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_13 <- function(d) {
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_14 <- function(d) {
  hist(d$x3, breaks = 10)
}

analyze_block_15 <- function(d) {
  boxplot(d$x3)
}

analyze_block_16 <- function(d) {
  mean(d$x4)
}

analyze_block_17 <- function(d) {
  sd(d$x4)
}

analyze_block_18 <- function(d) {
  cor(d$x4, d$y)
}

analyze_block_19 <- function(d) {
  hist(d$x4, breaks = 10)
}

analyze_block_20 <- function(d) {
  boxplot(d$x4)
}

analyze_block_21 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_22 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_23 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_24 <- function(d) {
  pairs(d[, c("x1", "x2", "y")])
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m$fitted.values, m$residuals)
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  abline(h = 0, col = "red")
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  confint(m)
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  anova(m)
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m)
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  qqnorm(m$residuals)
  qqline(m$residuals)
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  hist(m$residuals)
}

analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)
}

analyze_block_36 <- function(d) {
  mean(d$x1[d$x1 > 0])
}

analyze_block_37 <- function(d) {
  sd(d$x1[d$x1 > 0])
}

analyze_block_38 <- function(d) {
  cor(d$x1[d$x1 > 0], d$y[d$x1 > 0])
}

analyze_block_39 <- function(d) {
  hist(d$x1[d$x1 > 0], breaks = 10)
}

analyze_block_40 <- function(d) {
  boxplot(d$x1[d$x1 > 0])
}

analyze_block_41 <- function(d) {
  mean(d$x2[d$x2 > 0])
}

analyze_block_42 <- function(d) {
  sd(d$x2[d$x2 > 0])
}

analyze_block_43 <- function(d) {
  cor(d$x2[d$x2 > 0], d$y[d$x2 > 0])
}

analyze_block_44 <- function(d) {
  hist(d$x2[d$x2 > 0], breaks = 10)
}

analyze_block_45 <- function(d) {
  boxplot(d$x2[d$x2 > 0])
}

analyze_block_46 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
}

analyze_block_47 <- function(d) {
  sd(d$y)
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)
}

analyze_block_51 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  confint(m)
}

analyze_block_52 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  anova(m)
}

analyze_block_53 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m)
}

analyze_block_54 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  qqnorm(m$residuals)
  qqline(m$residuals)
}

analyze_block_55 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  hist(m$residuals)
}

analyze_block_56 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m$fitted.values, m$residuals)
  abline(h = 0, col = "red")
}

analyze_block_57 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_58 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)
}

analyze_block_59 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)
}

analyze_block_60 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  confint(m)
}

# ---- main ----
set.seed(123)
d <- make_data()

# ---- analysis ----
results <- list()
results$block1 <- analyze_block_1(d)
results$block2 <- analyze_block_2(d)
results$block3 <- analyze_block_3(d)
results$block4 <- analyze_block_4(d)
results$block5 <- analyze_block_5(d)
results$block6 <- analyze_block_6(d)
results$block7 <- analyze_block_7(d)
results$block8 <- analyze_block_8(d)
results$block9 <- analyze_block_9(d)
results$block10 <- analyze_block_10(d)
results$block11 <- analyze_block_11(d)
results$block12 <- analyze_block_12(d)
results$block13 <- analyze_block_13(d)
results$block14 <- analyze_block_14(d)
results$block15 <- analyze_block_15(d)
results$block16 <- analyze_block_16(d)
results$block17 <- analyze_block_17(d)
results$block18 <- analyze_block_18(d)
results$block19 <- analyze_block_19(d)
results$block20 <- analyze_block_20(d)
results$block21 <- analyze_block_21(d)
results$block22 <- analyze_block_22(d)
results$block23 <- analyze_block_23(d)
results$block24 <- analyze_block_24(d)
results$block25 <- analyze_block_25(d)
results$block26 <- analyze_block_26(d)
results$block27 <- analyze_block_27(d)
results$block28 <- analyze_block_28(d)
results$block29 <- analyze_block_29(d)
results$block30 <- analyze_block_30(d)
results$block31 <- analyze_block_31(d)
results$block32 <- analyze_block_32(d)
results$block33 <- analyze_block_33(d)
results$block34 <- analyze_block_34(d)
results$block35 <- analyze_block_35(d)
results$block36 <- analyze_block_36(d)
results$block37 <- analyze_block_37(d)
results$block38 <- analyze_block_38(d)
results$block39 <- analyze_block_39(d)
results$block40 <- analyze_block_40(d)
results$block41 <- analyze_block_41(d)
results$block42 <- analyze_block_42(d)
results$block43 <- analyze_block_43(d)
results$block44 <- analyze_block_44(d)
results$block45 <- analyze_block_45(d)
results$block46 <- analyze_block_46(d)
results$block47 <- analyze_block_47(d)
results$block48 <- analyze_block_48(d)
results$block49 <- analyze_block_49(d)
results$block50 <- analyze_block_50(d)
results$block51 <- analyze_block_51(d)
results$block52 <- analyze_block_52(d)
results$block53 <- analyze_block_53(d)
results$block54 <- analyze_block_54(d)
results$block55 <- analyze_block_55(d)
results$block56 <- analyze_block_56(d)
results$block57 <- analyze_block_57(d)
results$block58 <- analyze_block_58(d)
results$block59 <- analyze_block_59(d)
results$block60 <- analyze_block_60(d)
