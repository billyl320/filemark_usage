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
  m <- lm(y ~ x1 + x2, data = d)            # [block 2]
  summary(m)
}

analyze_block_3 <- function(d) {
  hist(d$x1, main = "Histogram of x1")
}

analyze_block_4 <- function(d) {
  plot(d$x1, d$y, main = "Scatterplot of x1 vs y")
}

analyze_block_5 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  boxplot(d$y ~ d$x1, main = "Boxplot of y by x1")
}

analyze_block_7 <- function(d) {
  sd(d$y)
}

analyze_block_8 <- function(d) {
  range(d$x2)
}

analyze_block_9 <- function(d) {
  quantile(d$x3, probs = c(0.25, 0.5, 0.75))
}

analyze_block_10 <- function(d) {
  table(is.na(d$x3))
}

analyze_block_11 <- function(d) {
  mean(d$x1, na.rm = TRUE)
}

analyze_block_12 <- function(d) {
  median(d$x2)
}

analyze_block_13 <- function(d) {
  sum(d$y > 0)
}

analyze_block_14 <- function(d) {
  d$x1_sq <- d$x1^2
  cor(d$x1_sq, d$y)
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 * x2, data = d)
  summary(m)
}

analyze_block_16 <- function(d) {
  plot(d$x1, d$x2, main = "Scatterplot of x1 vs x2")
}

analyze_block_17 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x1, y = y)) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_18 <- function(d) {
  d$x1_abs <- abs(d$x1)
  cor(d$x1_abs, d$y)
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_20 <- function(d) {
  d$y_sq <- d$y^2
  plot(d$y, d$y_sq, main = "Scatterplot of y vs y^2")
}

analyze_block_21 <- function(d) {
  library(dplyr)
  d %>% filter(x1 > 0) %>% summarize(mean(y))
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1, data = d)
  predict(m, newdata = data.frame(x1 = 2))
}

analyze_block_23 <- function(d) {
  sd(d$x2)
}

analyze_block_24 <- function(d) {
  max(d$x3, na.rm = TRUE)
}

analyze_block_25 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 25]
  sd(z)
}

analyze_block_26 <- function(d) {
  sum(d$x2 > 1)
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  anova(m)
}

analyze_block_28 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_29 <- function(d) {
  plot(d$x2, d$x3, main = "Scatterplot of x2 vs x3")
}

analyze_block_30 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 30]
  mean(z)
}

analyze_block_31 <- function(d) {
  sum(d$y < -1)
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2 + x1:x2, data = d)
  summary(m)
}

analyze_block_33 <- function(d) {
  hist(d$x2, main = "Histogram of x2")
}

analyze_block_34 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_35 <- function(d) {
  quantile(d$y, probs = c(0.9, 0.95, 0.99))
}

analyze_block_36 <- function(d) {
  table(d$x1 > 0)
}

analyze_block_37 <- function(d) {
  mean(d$x1, na.rm = TRUE)
}

analyze_block_38 <- function(d) {
  median(d$x3, na.rm = TRUE)
}

analyze_block_39 <- function(d) {
  sum(d$y > 1)
}

analyze_block_40 <- function(d) {
  d$x2_sq <- d$x2^2
  cor(d$x2_sq, d$y)
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 * x3, data = d)
  summary(m)
}

analyze_block_42 <- function(d) {
  plot(d$x3, d$x1, main = "Scatterplot of x3 vs x1")
}

analyze_block_43 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x2, y = y)) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_44 <- function(d) {
  d$x3_abs <- abs(d$x3)
  cor(d$x3_abs, d$y, use = "complete.obs")
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_46 <- function(d) {
  d$y_sq <- d$y^2
  plot(d$y, d$y_sq, main = "Scatterplot of y vs y^2")
}

analyze_block_47 <- function(d) {
  library(dplyr)
  d %>% filter(x2 > 0) %>% summarize(mean(y))
}

analyze_block_48 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)                     # [block 48]
  sdv <- sd(d$x3, na.rm = TRUE)
  rng <- range(d$x3, na.rm = TRUE)
  list(mu = mu, sdv = sdv, rng = rng)
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = data.frame(x1 = 1, x2 = 1))
}

analyze_block_50 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 50]
  sd(z)
}

analyze_block_51 <- function(d) {
  sum(d$x2 > 2)
}

analyze_block_52 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  anova(m)
}

analyze_block_53 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_54 <- function(d) {
  plot(d$x2, d$x3, main = "Scatterplot of x2 vs x3")
}

analyze_block_55 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1) # [block 55]
  mean(z)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Example usage:
result1 <- analyze_block_1(d)
print(result1)

result2 <- analyze_block_2(d)
print(result2)

result25 <- analyze_block_25(d)
print(result25)

result48 <- analyze_block_48(d)
print(result48)

result50 <- analyze_block_50(d)
print(result50)
