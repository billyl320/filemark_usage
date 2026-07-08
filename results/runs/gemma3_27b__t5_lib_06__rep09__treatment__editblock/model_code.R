# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + 3*x2 + 0.5*x3 + rnorm(n, sd = 0.5)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  data.frame(x1, x2, x3, y, g)
}

analyze_block_1 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_2 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_3 <- function(d) {
  table(d$g)
}

analyze_block_4 <- function(d) {
  sd(d$y)
}

analyze_block_5 <- function(d) {
  range(d$x1)
}

analyze_block_6 <- function(d) {
  quantile(d$y, probs = c(0.25, 0.75))
}

analyze_block_7 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_8 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_9 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_10 <- function(d) {
  cnt <- sum(d$x1 > 1)
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  AIC(m)
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  anova(m)
}

analyze_block_13 <- function(d) {
  pairs(d[, c("x1", "x2", "x3", "y")])
}

analyze_block_14 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x1, y = y)) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_15 <- function(d) {
  d$x1_sq <- d$x1^2
  m <- lm(y ~ x1 + x2 + x1_sq, data = d)
  summary(m)$coefficients
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 * x2, data = d)
  summary(m)$coefficients
}

analyze_block_17 <- function(d) {
  library(dplyr)
  d %>% group_by(g) %>% summarize(mean(y))
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  confint(m)
}

analyze_block_19 <- function(d) {
  plot(predict(lm(y ~ x1 + x2, data = d)), residuals(lm(y ~ x1 + x2, data = d)))
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rsq <- summary(m)$r.squared
}

analyze_block_21 <- function(d) {
  library(MASS)
  m <- lm(y ~ x1 + x2, data = d)
  boxcox(m, plotit = FALSE)
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  influence(m)
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  dwtest(m)
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  coef(m)
}

analyze_block_25 <- function(d) {
  cnt <- sum(d$x1 > 1)
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_27 <- function(d) {
  sd(d$x3, na.rm = TRUE)
}

analyze_block_28 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = data.frame(x1 = 2, x2 = 3))
}

analyze_block_30 <- function(d) {
  cor(d$x2, d$x3)
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  residuals(m)
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  fitted(m)
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m)
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  anova(m)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  coef(m)
}

analyze_block_37 <- function(d) {
  mu <- mean(d$x3, na.rm = TRUE)
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = d)
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  residuals(m)
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  r.squared <- summary(m)$r.squared
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m)
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_43 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = d)
}

analyze_block_45 <- function(d) {
  cnt <- sum(d$x1 > 1)
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_47 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_48 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
}

analyze_block_49 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
}

analyze_block_50 <- function(d) {
  cnt <- sum(d$x1 > 1)
}

analyze_block_51 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_52 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_53 <- function(d) {
  gm <- tapply(d$y, d$g, mean)
}

analyze_block_54 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_55 <- function(d) {
  cnt <- sum(d$x1 > 1)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Print results for the first few blocks
print("Block 1:")
print(analyze_block_1(d))

print("Block 2:")
print(analyze_block_2(d))

print("Block 3:")
print(analyze_block_3(d))

print("Block 10:")
print(analyze_block_10(d))

print("Block 25:")
print(analyze_block_25(d))

print("Block 28:")
print(analyze_block_28(d))

print("Block 37:")
print(analyze_block_37(d))

print("Block 47:")
print(analyze_block_47(d))

print("Block 50:")
print(analyze_block_50(d))
