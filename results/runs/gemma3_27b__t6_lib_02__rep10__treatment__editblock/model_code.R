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
  summary(m)$coefficients[1, 1]
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)$coefficients[1, 1]
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x3, data = d)
  summary(m)$coefficients[1, 1]
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[1, 1]
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  summary(m)$coefficients[1, 1]
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  summary(m)$coefficients[1, 1]
}

analyze_block_21 <- function(d) {
  hist(d$x1)
}

analyze_block_22 <- function(d) {
  hist(d$x2)
}

analyze_block_23 <- function(d) {
  hist(d$x3)
}

analyze_block_24 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_25 <- function(d) {
  plot(d$x2, d$y)
}

analyze_block_26 <- function(d) {
  plot(d$x3, d$y)
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1, data = d)
  abline(m, col = "red")
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x2, data = d)
  abline(m, col = "red")
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x3, data = d)
  abline(m, col = "red")
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  summary(m)$r.squared
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  summary(m)$r.squared
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$r.squared
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$residuals[1]
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)$residuals[1]
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x3, data = d)
  summary(m)$residuals[1]
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$residuals[1]
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  summary(m)$residuals[1]
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  summary(m)$residuals[1]
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$residuals[1]
}

analyze_block_41 <- function(d) {
  quantile(d$y, 0.25)
}

analyze_block_42 <- function(d) {
  quantile(d$y, 0.5)
}

analyze_block_43 <- function(d) {
  quantile(d$y, 0.75)
}

analyze_block_44 <- function(d) {
  sd(d$y) / mean(d$y)
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$coefficients[2, 2]
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)$coefficients[2, 2]
}

analyze_block_47 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
  gm
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[2, 2]
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x3, data = d)
  summary(m)$coefficients[2, 2]
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x2 + x3, data = d)
  summary(m)$coefficients[2, 2]
}

analyze_block_51 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[2, 2]
}

analyze_block_52 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[3, 2]
}

analyze_block_53 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[4, 2]
}

analyze_block_54 <- function(d) {
  d$g <- sample(c("A", "B"), nrow(d), replace = TRUE)
  aggregate(y ~ g, data = d, mean)
}

analyze_block_55 <- function(d) {
  d$g <- sample(c("A", "B"), nrow(d), replace = TRUE)
  aggregate(y ~ g, data = d, sd)
}

analyze_block_56 <- function(d) {
  d$g <- sample(c("A", "B"), nrow(d), replace = TRUE)
  m <- lm(y ~ x1 + g, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_57 <- function(d) {
  d$g <- sample(c("A", "B"), nrow(d), replace = TRUE)
  m <- lm(y ~ x2 + g, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_58 <- function(d) {
  d$g <- sample(c("A", "B"), nrow(d), replace = TRUE)
  m <- lm(y ~ x3 + g, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_59 <- function(d) {
  m <- lm(y ~ x1, data = d)
  predict(m, newdata = data.frame(x1 = 0))
}

analyze_block_60 <- function(d) {
  m <- lm(y ~ x2, data = d)
  predict(m, newdata = data.frame(x2 = 0))
}

# ---- main ----
set.seed(123)
d <- make_data()

# Add group variable for blocks 54-58
d$g <- sample(c("A", "B"), nrow(d), replace = TRUE)

cat("Block 1:", analyze_block_1(d), "\n")
cat("Block 2:", analyze_block_2(d), "\n")
cat("Block 3:", analyze_block_3(d), "\n")
cat("Block 4:", analyze_block_4(d), "\n")
cat("Block 5:", analyze_block_5(d), "\n")
cat("Block 6:", analyze_block_6(d), "\n")
cat("Block 7:", analyze_block_7(d), "\n")
cat("Block 8:", analyze_block_8(d), "\n")
cat("Block 9:", analyze_block_9(d), "\n")
cat("Block 10:", analyze_block_10(d), "\n")
cat("Block 11:", analyze_block_11(d), "\n")
cat("Block 12:", analyze_block_12(d), "\n")
cat("Block 13:", analyze_block_13(d), "\n")
cat("Block 14:", analyze_block_14(d), "\n")
cat("Block 15:", analyze_block_15(d), "\n")
cat("Block 16:", analyze_block_16(d), "\n")
cat("Block 17:", analyze_block_17(d), "\n")
cat("Block 18:", analyze_block_18(d), "\n")
cat("Block 19:", analyze_block_19(d), "\n")
cat("Block 20:", analyze_block_20(d), "\n")
analyze_block_21(d)
analyze_block_22(d)
analyze_block_23(d)
analyze_block_24(d)
analyze_block_25(d)
analyze_block_26(d)
analyze_block_27(d)
analyze_block_28(d)
analyze_block_29(d)
cat("Block 30:", analyze_block_30(d), "\n")
cat("Block 31:", analyze_block_31(d), "\n")
cat("Block 32:", analyze_block_32(d), "\n")
cat("Block 33:", analyze_block_33(d), "\n")
cat("Block 34:", analyze_block_34(d), "\n")
cat("Block 35:", analyze_block_35(d), "\n")
cat("Block 36:", analyze_block_36(d), "\n")
cat("Block 37:", analyze_block_37(d), "\n")
cat("Block 38:", analyze_block_38(d), "\n")
cat("Block 39:", analyze_block_39(d), "\n")
cat("Block 40:", analyze_block_40(d), "\n")
cat("Block 41:", analyze_block_41(d), "\n")
cat("Block 42:", analyze_block_42(d), "\n")
cat("Block 43:", analyze_block_43(d), "\n")
cat("Block 44:", analyze_block_44(d), "\n")
cat("Block 45:", analyze_block_45(d), "\n")
cat("Block 46:", analyze_block_46(d), "\n")
cat("Block 47:", analyze_block_47(d), "\n")
cat("Block 48:", analyze_block_48(d), "\n")
cat("Block 49:", analyze_block_49(d), "\n")
cat("Block 50:", analyze_block_50(d), "\n")
cat("Block 51:", analyze_block_51(d), "\n")
cat("Block 52:", analyze_block_52(d), "\n")
cat("Block 53:", analyze_block_53(d), "\n")
cat("Block 54:", analyze_block_54(d), "\n")
cat("Block 55:", analyze_block_55(d), "\n")
cat("Block 56:", analyze_block_56(d), "\n")
cat("Block 57:", analyze_block_57(d), "\n")
cat("Block 58:", analyze_block_58(d), "\n")
cat("Block 59:", analyze_block_59(d), "\n")
cat("Block 60:", analyze_block_60(d), "\n")
