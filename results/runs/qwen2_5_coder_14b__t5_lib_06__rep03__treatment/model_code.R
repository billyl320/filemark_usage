# ---- seed.R ----

make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  y <- 2 * x1 + 3 * x2 + rnorm(n, sd = 0.5)
  g <- sample(c("A", "B"), size = n, replace = TRUE)
  data.frame(y = y, x1 = x1, x2 = x2, g = g)
}

# ---- analysis functions ----

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 1]
  summary(m)
}

analyze_block_2 <- function(d) {
  coef(lm(y ~ x1 + x2, data = d))           # [block 2]
}

analyze_block_3 <- function(d) {
  predict(lm(y ~ x1 + x2, data = d), newdata = data.frame(x1 = 0, x2 = 0)) # [block 3]
}

analyze_block_4 <- function(d) {
  residuals(lm(y ~ x1 + x2, data = d))      # [block 4]
}

analyze_block_5 <- function(d) {
  plot(d$x1, d$y, main = "Scatterplot of y vs x1", xlab = "x1", ylab = "y") # [block 5]
}

analyze_block_6 <- function(d) {
  plot(d$x2, d$y, main = "Scatterplot of y vs x2", xlab = "x2", ylab = "y") # [block 6]
}

analyze_block_7 <- function(d) {
  pairs(d[, c("y", "x1", "x2")])           # [block 7]
}

analyze_block_8 <- function(d) {
  cor(d[, c("y", "x1", "x2")])            # [block 8]
}

analyze_block_9 <- function(d) {
  hist(d$y, main = "Histogram of y", xlab = "y") # [block 9]
}

analyze_block_10 <- function(d) {
  hist(d$x1, main = "Histogram of x1", xlab = "x1") # [block 10]
}

analyze_block_11 <- function(d) {
  hist(d$x2, main = "Histogram of x2", xlab = "x2") # [block 11]
}

analyze_block_12 <- function(d) {
  boxplot(d$y ~ d$g, main = "Boxplot of y by g", xlab = "Group", ylab = "y") # [block 12]
}

analyze_block_13 <- function(d) {
  boxplot(d$x1 ~ d$g, main = "Boxplot of x1 by g", xlab = "Group", ylab = "x1") # [block 13]
}

analyze_block_14 <- function(d) {
  boxplot(d$x2 ~ d$g, main = "Boxplot of x2 by g", xlab = "Group", ylab = "x2") # [block 14]
}

analyze_block_15 <- function(d) {
  anova(lm(y ~ g + x1 + x2, data = d))      # [block 15]
}

analyze_block_16 <- function(d) {
  anova(lm(y ~ x1 * x2, data = d))         # [block 16]
}

analyze_block_17 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 17]
  sd <- sd(d$x3, na.rm = TRUE)
  list(mu = mu, sd = sd)
}

analyze_block_18 <- function(d) {
  tapply(d$y, d$g, mean)                   # [block 18]
}

analyze_block_19 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 19]
  list(z = z)
}

analyze_block_20 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 20]
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 21]
  summary(m)
}

analyze_block_22 <- function(d) {
  coef(lm(y ~ x1 + x2, data = d))           # [block 22]
}

analyze_block_23 <- function(d) {
  predict(lm(y ~ x1 + x2, data = d), newdata = data.frame(x1 = 0, x2 = 0)) # [block 23]
}

analyze_block_24 <- function(d) {
  residuals(lm(y ~ x1 + x2, data = d))      # [block 24]
}

analyze_block_25 <- function(d) {
  plot(d$x1, d$y, main = "Scatterplot of y vs x1", xlab = "x1", ylab = "y") # [block 25]
}

analyze_block_26 <- function(d) {
  plot(d$x2, d$y, main = "Scatterplot of y vs x2", xlab = "x2", ylab = "y") # [block 26]
}

analyze_block_27 <- function(d) {
  pairs(d[, c("y", "x1", "x2")])           # [block 27]
}

analyze_block_28 <- function(d) {
  tapply(d$y, d$g, mean)                   # [block 28]
}

analyze_block_29 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 29]
  list(z = z)
}

analyze_block_30 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 30]
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 31]
  summary(m)
}

analyze_block_32 <- function(d) {
  coef(lm(y ~ x1 + x2, data = d))           # [block 32]
}

analyze_block_33 <- function(d) {
  predict(lm(y ~ x1 + x2, data = d), newdata = data.frame(x1 = 0, x2 = 0)) # [block 33]
}

analyze_block_34 <- function(d) {
  residuals(lm(y ~ x1 + x2, data = d))      # [block 34]
}

analyze_block_35 <- function(d) {
  plot(d$x1, d$y, main = "Scatterplot of y vs x1", xlab = "x1", ylab = "y") # [block 35]
}

analyze_block_36 <- function(d) {
  plot(d$x2, d$y, main = "Scatterplot of y vs x2", xlab = "x2", ylab = "y") # [block 36]
}

analyze_block_37 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)           # [block 37]
  sd <- sd(d$x3, na.rm = TRUE)
  list(mu = mu, sd = sd)
}

analyze_block_38 <- function(d) {
  tapply(d$y, d$g, mean)                   # [block 38]
}

analyze_block_39 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 39]
  list(z = z)
}

analyze_block_40 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 40]
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 41]
  summary(m)
}

analyze_block_42 <- function(d) {
  coef(lm(y ~ x1 + x2, data = d))           # [block 42]
}

analyze_block_43 <- function(d) {
  predict(lm(y ~ x1 + x2, data = d), newdata = data.frame(x1 = 0, x2 = 0)) # [block 43]
}

analyze_block_44 <- function(d) {
  residuals(lm(y ~ x1 + x2, data = d))      # [block 44]
}

analyze_block_45 <- function(d) {
  plot(d$x1, d$y, main = "Scatterplot of y vs x1", xlab = "x1", ylab = "y") # [block 45]
}

analyze_block_46 <- function(d) {
  plot(d$x2, d$y, main = "Scatterplot of y vs x2", xlab = "x2", ylab = "y") # [block 46]
}

analyze_block_47 <- function(d) {
  pairs(d[, c("y", "x1", "x2")])           # [block 47]
}

analyze_block_48 <- function(d) {
  tapply(d$y, d$g, mean)                   # [block 48]
}

analyze_block_49 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)      # [block 49]
  list(z = z)
}

analyze_block_50 <- function(d) {
  cnt <- sum(d$x1 > 1)                     # [block 50]
  prop <- cnt / nrow(d)
  list(count = cnt, proportion = prop)
}

# ---- driver code ----

set.seed(42)
d <- make_data()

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
