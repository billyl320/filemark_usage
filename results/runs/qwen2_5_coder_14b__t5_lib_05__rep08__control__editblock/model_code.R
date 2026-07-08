# ---- data generation ----
make_data <- function() {
  n <- 500
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n, mean = 0, sd = 2)
  )
  d$x3[sample(1:n, size = 50)] <- NA  # Introduce some missing values
  d$y <- with(d, 2 * x1 + 3 * x2 + 4 * x3 + rnorm(n))
  return(d)
}

# ---- analysis blocks ----
analyze_block_1 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_2 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_3 <- function(d) {
  mean(d$x1)
}

analyze_block_4 <- function(d) {
  sd(d$x1)
}

analyze_block_5 <- function(d) {
  median(d$x1)
}

analyze_block_6 <- function(d) {
  quantile(d$x1, probs = c(0.25, 0.75))
}

analyze_block_7 <- function(d) {
  hist(d$x1, main = "Histogram of x1", xlab = "x1")
}

analyze_block_8 <- function(d) {
  boxplot(d$x1, main = "Boxplot of x1", ylab = "x1")
}

analyze_block_9 <- function(d) {
  plot(d$x1, d$y, main = "Scatterplot of y vs x1", xlab = "x1", ylab = "y")
}

analyze_block_10 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_11 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_12 <- function(d) {
  mean(d$x2)
}

analyze_block_13 <- function(d) {
  sd(d$x2)
}

analyze_block_14 <- function(d) {
  median(d$x2)
}

analyze_block_15 <- function(d) {
  quantile(d$x2, probs = c(0.25, 0.75))
}

analyze_block_16 <- function(d) {
  hist(d$x2, main = "Histogram of x2", xlab = "x2")
}

analyze_block_17 <- function(d) {
  boxplot(d$x2, main = "Boxplot of x2", ylab = "x2")
}

analyze_block_18 <- function(d) {
  plot(d$x2, d$y, main = "Scatterplot of y vs x2", xlab = "x2", ylab = "y")
}

analyze_block_19 <- function(d) {
  summary(lm(y ~ x3 + x1, data = d))
}

analyze_block_20 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_21 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_22 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_23 <- function(d) {
  median(d$x3, na.rm = TRUE)
}

analyze_block_24 <- function(d) {
  quantile(d$x3, probs = c(0.25, 0.75), na.rm = TRUE)
}

analyze_block_25 <- function(d) {
  hist(d$x3, main = "Histogram of x3", xlab = "x3")
}

analyze_block_26 <- function(d) {
  boxplot(d$x3, main = "Boxplot of x3", ylab = "x3")
}

analyze_block_27 <- function(d) {
  plot(d$x3, d$y, main = "Scatterplot of y vs x3", xlab = "x3", ylab = "y")
}

analyze_block_28 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_29 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_30 <- function(d) {
  mean(d$x1)
}

analyze_block_31 <- function(d) {
  sd(d$x1)
}

analyze_block_32 <- function(d) {
  median(d$x1)
}

analyze_block_33 <- function(d) {
  quantile(d$x1, probs = c(0.25, 0.75))
}

analyze_block_34 <- function(d) {
  hist(d$x1, main = "Histogram of x1", xlab = "x1")
}

analyze_block_35 <- function(d) {
  boxplot(d$x1, main = "Boxplot of x1", ylab = "x1")
}

analyze_block_36 <- function(d) {
  plot(d$x1, d$y, main = "Scatterplot of y vs x1", xlab = "x1", ylab = "y")
}

analyze_block_37 <- function(d) {
  summary(lm(y ~ x2 + x3, data = d))
}

analyze_block_38 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_39 <- function(d) {
  mean(d$x2)
}

analyze_block_40 <- function(d) {
  sd(d$x2)
}

analyze_block_41 <- function(d) {
  median(d$x2)
}

analyze_block_42 <- function(d) {
  quantile(d$x2, probs = c(0.25, 0.75))
}

analyze_block_43 <- function(d) {
  hist(d$x2, main = "Histogram of x2", xlab = "x2")
}

analyze_block_44 <- function(d) {
  boxplot(d$x2, main = "Boxplot of x2", ylab = "x2")
}

analyze_block_45 <- function(d) {
  plot(d$x2, d$y, main = "Scatterplot of y vs x2", xlab = "x2", ylab = "y")
}

analyze_block_46 <- function(d) {
  summary(lm(y ~ x3 + x1, data = d))
}

analyze_block_47 <- function(d) {
  cor(d$x3, d$y)
}

analyze_block_48 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_49 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_50 <- function(d) {
  median(d$x3, na.rm = TRUE)
}

analyze_block_51 <- function(d) {
  quantile(d$x3, probs = c(0.25, 0.75), na.rm = TRUE)
}

analyze_block_52 <- function(d) {
  hist(d$x3, main = "Histogram of x3", xlab = "x3")
}

analyze_block_53 <- function(d) {
  boxplot(d$x3, main = "Boxplot of x3", ylab = "x3")
}

analyze_block_54 <- function(d) {
  plot(d$x3, d$y, main = "Scatterplot of y vs x3", xlab = "x3", ylab = "y")
}

analyze_block_55 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

# ---- driver ----
set.seed(42)
d <- make_data()
res_1 <- analyze_block_1(d)
res_2 <- analyze_block_2(d)
res_3 <- analyze_block_3(d)
res_4 <- analyze_block_4(d)
res_5 <- analyze_block_5(d)
res_6 <- analyze_block_6(d)
res_7 <- analyze_block_7(d)
res_8 <- analyze_block_8(d)
res_9 <- analyze_block_9(d)
res_10 <- analyze_block_10(d)
res_11 <- analyze_block_11(d)
res_12 <- analyze_block_12(d)
res_13 <- analyze_block_13(d)
res_14 <- analyze_block_14(d)
res_15 <- analyze_block_15(d)
res_16 <- analyze_block_16(d)
res_17 <- analyze_block_17(d)
res_18 <- analyze_block_18(d)
res_19 <- analyze_block_19(d)
res_20 <- analyze_block_20(d)
res_21 <- analyze_block_21(d)
res_22 <- analyze_block_22(d)
res_23 <- analyze_block_23(d)
res_24 <- analyze_block_24(d)
res_25 <- analyze_block_25(d)
res_26 <- analyze_block_26(d)
res_27 <- analyze_block_27(d)
res_28 <- analyze_block_28(d)
res_29 <- analyze_block_29(d)
res_30 <- analyze_block_30(d)
res_31 <- analyze_block_31(d)
res_32 <- analyze_block_32(d)
res_33 <- analyze_block_33(d)
res_34 <- analyze_block_34(d)
res_35 <- analyze_block_35(d)
res_36 <- analyze_block_36(d)
res_37 <- analyze_block_37(d)
res_38 <- analyze_block_38(d)
res_39 <- analyze_block_39(d)
res_40 <- analyze_block_40(d)
res_41 <- analyze_block_41(d)
res_42 <- analyze_block_42(d)
res_43 <- analyze_block_43(d)
res_44 <- analyze_block_44(d)
res_45 <- analyze_block_45(d)
res_46 <- analyze_block_46(d)
res_47 <- analyze_block_47(d)
res_48 <- analyze_block_48(d)
res_49 <- analyze_block_49(d)
res_50 <- analyze_block_50(d)
res_51 <- analyze_block_51(d)
res_52 <- analyze_block_52(d)
res_53 <- analyze_block_53(d)
res_54 <- analyze_block_54(d)
res_55 <- analyze_block_55(d)
