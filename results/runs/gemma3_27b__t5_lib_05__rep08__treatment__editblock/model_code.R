# ---- functions ----

make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  x3[sample(1:n, 20)] <- NA  # Introduce some missing values
  y <- 2*x1 + 1*x2 + 0.5*x3 + rnorm(n, 0, 1)
  data.frame(y, x1, x2, x3)
}

analyze_block_1 <- function(d) {
  summary(d)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)            # [block 2]
  summary(m)
}

analyze_block_3 <- function(d) {
  hist(d$y, main = "Histogram of y")
}

analyze_block_4 <- function(d) {
  plot(d$x1, d$y, main = "Scatterplot of x1 vs y")
}

analyze_block_5 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  sd(d$y)
}

analyze_block_7 <- function(d) {
  mean(d$x1)
}

analyze_block_8 <- function(d) {
  quantile(d$y, probs = c(0.25, 0.5, 0.75))
}

analyze_block_9 <- function(d) {
  boxplot(d$y, main = "Boxplot of y")
}

analyze_block_10 <- function(d) {
  pairs(d)
}

analyze_block_11 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x1, y = y)) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  confint(m)
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  anova(m)
}

analyze_block_14 <- function(d) {
  plot(m$fitted.values, m$residuals, main = "Residual Plot")
}

analyze_block_15 <- function(d) {
  qqnorm(rstandard(m))
  qqline(rstandard(m))
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$r.squared
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  coef(m)
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = data.frame(x1 = 1, x2 = 1))
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = data.frame(x1 = 2, x2 = 3), interval = "confidence")
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  residuals(m)
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  influence(m)
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(hatvalues(m))
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(dffits(m))
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(cooksd(m))
}

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  sd(z)
}

analyze_block_26 <- function(d) {
  hist(d$x2, main = "Histogram of x2")
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_28 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_29 <- function(d) {
  boxplot(d$x3, main = "Boxplot of x3")
}

analyze_block_30 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 30]
  sd(z)
}

analyze_block_31 <- function(d) {
  hist(d$y, main = "Histogram of y")
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_33 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_34 <- function(d) {
  boxplot(d$y, main = "Boxplot of y")
}

analyze_block_35 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 35]
  sd(z)
}

analyze_block_36 <- function(d) {
  hist(d$x2, main = "Histogram of x2")
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_38 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_39 <- function(d) {
  boxplot(d$x3, main = "Boxplot of x3")
}

analyze_block_40 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 40]
  sd(z)
}

analyze_block_41 <- function(d) {
  hist(d$y, main = "Histogram of y")
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_43 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_44 <- function(d) {
  boxplot(d$y, main = "Boxplot of y")
}

analyze_block_45 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 45]
  sd(z)
}

analyze_block_46 <- function(d) {
  hist(d$x2, main = "Histogram of x2")
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 48]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_49 <- function(d) {
  boxplot(d$y, main = "Boxplot of y")
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  sd(z)
}

analyze_block_51 <- function(d) {
  hist(d$y, main = "Histogram of y")
}

analyze_block_52 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_53 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_54 <- function(d) {
  boxplot(d$y, main = "Boxplot of y")
}

analyze_block_55 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 55]
  sd(z)
}

# ---- main ----

set.seed(123)
d <- make_data()

# Example usage:
# result <- analyze_block_1(d)
# print(result)
