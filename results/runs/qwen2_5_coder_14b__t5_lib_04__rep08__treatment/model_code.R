# ---- functions ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  y <- 2 * x1 + 3 * x2 + rnorm(n)
  data.frame(x1 = x1, x2 = x2, g = g, y = y)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  # [block 1]
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  # [block 2]
  mean(d$y)
}

analyze_block_3 <- function(d) {
  # [block 3]
  sd(d$x2)
}

analyze_block_4 <- function(d) {
  # [block 4]
  cor(d$x1, d$x2)
}

analyze_block_5 <- function(d) {
  # [block 5]
  t.test(d$y ~ d$g)
}

analyze_block_6 <- function(d) {
  # [block 6]
  lm(y ~ x1 + x2, data = d)
}

analyze_block_7 <- function(d) {
  # [block 7]
  predict(lm(y ~ x1 + x2, data = d), newdata = data.frame(x1 = c(0, 1), x2 = c(0, 1)))
}

analyze_block_8 <- function(d) {
  # [block 8]
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_9 <- function(d) {
  # [block 9]
  coef(lm(y ~ x1 + x2, data = d))
}

analyze_block_10 <- function(d) {
  # [block 10]
  residuals(lm(y ~ x1 + x2, data = d))
}

analyze_block_11 <- function(d) {
  # [block 11]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(z)
}

analyze_block_12 <- function(d) {
  # [block 12]
  boxplot(d$y ~ d$g, main = "Boxplot of y by g")
}

analyze_block_13 <- function(d) {
  # [block 13]
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_14 <- function(d) {
  # [block 14]
  confint(lm(y ~ x1 + x2, data = d))
}

analyze_block_15 <- function(d) {
  # [block 15]
  anova(lm(y ~ x1 + x2, data = d))
}

analyze_block_16 <- function(d) {
  # [block 16]
  plot(d$x1, d$y, main = "Scatterplot of y vs x1")
}

analyze_block_17 <- function(d) {
  # [block 17]
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

analyze_block_18 <- function(d) {
  # [block 18]
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_19 <- function(d) {
  # [block 19]
  mean(d$x3, na.rm = TRUE)
}

analyze_block_20 <- function(d) {
  # [block 20]
  table(d$g)
}

analyze_block_21 <- function(d) {
  # [block 21]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(z)
}

analyze_block_22 <- function(d) {
  # [block 22]
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

analyze_block_23 <- function(d) {
  # [block 23]
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_24 <- function(d) {
  # [block 24]
  mean(d$x3, na.rm = TRUE)
}

analyze_block_25 <- function(d) {
  # [block 25]
  table(d$g)
}

analyze_block_26 <- function(d) {
  # [block 26]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(z)
}

analyze_block_27 <- function(d) {
  # [block 27]
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

analyze_block_28 <- function(d) {
  # [block 28]
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_29 <- function(d) {
  # [block 29]
  mean(d$x3, na.rm = TRUE)
}

analyze_block_30 <- function(d) {
  # [block 30]
  table(d$g)
}

analyze_block_31 <- function(d) {
  # [block 31]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(z)
}

analyze_block_32 <- function(d) {
  # [block 32]
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

analyze_block_33 <- function(d) {
  # [block 33]
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_34 <- function(d) {
  # [block 34]
  mean(d$x3, na.rm = TRUE)
}

analyze_block_35 <- function(d) {
  # [block 35]
  table(d$g)
}

analyze_block_36 <- function(d) {
  # [block 36]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(z)
}

analyze_block_37 <- function(d) {
  # [block 37]
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

analyze_block_38 <- function(d) {
  # [block 38]
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_39 <- function(d) {
  # [block 39]
  mean(d$x3, na.rm = TRUE)
}

analyze_block_40 <- function(d) {
  # [block 40]
  table(d$g)
}

analyze_block_41 <- function(d) {
  # [block 41]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(z)
}

analyze_block_42 <- function(d) {
  # [block 42]
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

analyze_block_43 <- function(d) {
  # [block 43]
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_44 <- function(d) {
  # [block 44]
  mean(d$x3, na.rm = TRUE)
}

analyze_block_45 <- function(d) {
  # [block 45]
  table(d$g)
}

analyze_block_46 <- function(d) {
  # [block 46]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(z)
}

analyze_block_47 <- function(d) {
  # [block 47]
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

analyze_block_48 <- function(d) {
  # [block 48]
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_49 <- function(d) {
  # [block 49]
  mean(d$x3, na.rm = TRUE)
}

analyze_block_50 <- function(d) {
  # [block 50]
  table(d$g)
}

analyze_block_51 <- function(d) {
  # [block 51]
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(z)
}

analyze_block_52 <- function(d) {
  # [block 52]
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

analyze_block_53 <- function(d) {
  # [block 53]
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_54 <- function(d) {
  # [block 54]
  mean(d$x3, na.rm = TRUE)
}

analyze_block_55 <- function(d) {
  # [block 55]
  table(d$g)
}

# ---- driver ----

set.seed(123)

d <- make_data()

results <- list(
  block_1 = analyze_block_1(d),
  block_2 = analyze_block_2(d),
  block_3 = analyze_block_3(d),
  block_4 = analyze_block_4(d),
  block_5 = analyze_block_5(d),
  block_6 = analyze_block_6(d),
  block_7 = analyze_block_7(d),
  block_8 = analyze_block_8(d),
  block_9 = analyze_block_9(d),
  block_10 = analyze_block_10(d),
  block_11 = analyze_block_11(d),
  block_12 = analyze_block_12(d),
  block_13 = analyze_block_13(d),
  block_14 = analyze_block_14(d),
  block_15 = analyze_block_15(d),
  block_16 = analyze_block_16(d),
  block_17 = analyze_block_17(d),
  block_18 = analyze_block_18(d),
  block_19 = analyze_block_19(d),
  block_20 = analyze_block_20(d),
  block_21 = analyze_block_21(d),
  block_22 = analyze_block_22(d),
  block_23 = analyze_block_23(d),
  block_24 = analyze_block_24(d),
  block_25 = analyze_block_25(d),
  block_26 = analyze_block_26(d),
  block_27 = analyze_block_27(d),
  block_28 = analyze_block_28(d),
  block_29 = analyze_block_29(d),
  block_30 = analyze_block_30(d),
  block_31 = analyze_block_31(d),
  block_32 = analyze_block_32(d),
  block_33 = analyze_block_33(d),
  block_34 = analyze_block_34(d),
  block_35 = analyze_block_35(d),
  block_36 = analyze_block_36(d),
  block_37 = analyze_block_37(d),
  block_38 = analyze_block_38(d),
  block_39 = analyze_block_39(d),
  block_40 = analyze_block_40(d),
  block_41 = analyze_block_41(d),
  block_42 = analyze_block_42(d),
  block_43 = analyze_block_43(d),
  block_44 = analyze_block_44(d),
  block_45 = analyze_block_45(d),
  block_46 = analyze_block_46(d),
  block_47 = analyze_block_47(d),
  block_48 = analyze_block_48(d),
  block_49 = analyze_block_49(d),
  block_50 = analyze_block_50(d),
  block_51 = analyze_block_51(d),
  block_52 = analyze_block_52(d),
  block_53 = analyze_block_53(d),
  block_54 = analyze_block_54(d),
  block_55 = analyze_block_55(d)
)

# Print results
print(results)
