# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- runif(n)
  x3 <- sample(c(0, 1), n, replace = TRUE)
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 + x3 + ifelse(g == "A", 1, 0) + rnorm(n, 0, 0.5)
  data.frame(x1, x2, x3, g, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x2)
}

analyze_block_3 <- function(d) {
  mean(d$x3)
}

analyze_block_4 <- function(d) {
  table(d$g)
}

analyze_block_5 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(model)$coefficients
}

analyze_block_7 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_8 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_9 <- function(d) {
  hist(d$y, main = "Histogram of y")
}

analyze_block_10 <- function(d) {
  pairs(d[, c("x1", "x2", "y")])
}

analyze_block_11 <- function(d) {
  model <- lm(y ~ x1 * x2, data = d)
  summary(model)$coefficients
}

analyze_block_12 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  anova(model)
}

analyze_block_13 <- function(d) {
  d$x1_sq <- d$x1^2
  model <- lm(y ~ x1 + x1_sq, data = d)
  summary(model)$coefficients
}

analyze_block_14 <- function(d) {
  d$x1_x2 <- d$x1 * d$x2
  model <- lm(y ~ x1 + x2 + x1_x2, data = d)
  summary(model)$coefficients
}

analyze_block_15 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  plot(model$fitted.values, model$residuals)
}

analyze_block_16 <- function(d) {
  qqnorm(model$residuals)
  qqline(model$residuals)
}

analyze_block_17 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x1, y = y, color = g)) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_18 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x2, y = y, color = g)) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_19 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x3, y = y, color = g)) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_20 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = g, y = y)) + geom_boxplot()
}

analyze_block_21 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  confint(model)
}

analyze_block_22 <- function(d) {
  mean(d$x1[d$x1 > 1])
}

analyze_block_23 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_24 <- function(d) {
  sd(d$x1)
}

analyze_block_25 <- function(d) {
  sum(d$x3)
}

analyze_block_26 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_27 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(model)$coefficients
}

analyze_block_28 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_29 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_30 <- function(d) {
  hist(d$y, main = "Histogram of y")
}

analyze_block_31 <- function(d) {
  pairs(d[, c("x1", "x2", "y")])
}

analyze_block_32 <- function(d) {
  model <- lm(y ~ x1 * x2, data = d)
  summary(model)$coefficients
}

analyze_block_33 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  anova(model)
}

analyze_block_34 <- function(d) {
  d$x1_sq <- d$x1^2
  model <- lm(y ~ x1 + x1_sq, data = d)
  summary(model)$coefficients
}

analyze_block_35 <- function(d) {
  d$x1_x2 <- d$x1 * d$x2
  model <- lm(y ~ x1 + x2 + x1_x2, data = d)
  summary(model)$coefficients
}

analyze_block_36 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  plot(model$fitted.values, model$residuals)
}

analyze_block_37 <- function(d) {
  qqnorm(model$residuals)
  qqline(model$residuals)
}

analyze_block_38 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x1, y = y, color = g)) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_39 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x2, y = y, color = g)) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_40 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x3, y = y, color = g)) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_41 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = g, y = y)) + geom_boxplot()
}

analyze_block_42 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  confint(model)
}

analyze_block_43 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_44 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_45 <- function(d) {
  sd(d$x1)
}

analyze_block_46 <- function(d) {
  sum(d$x3)
}

analyze_block_47 <- function(d) {
  cor(d$x2, d$y)
}

analyze_block_48 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_49 <- function(d) {
  sd(d$x1)
}

analyze_block_50 <- function(d) {
  sum(d$x1 > 1)
}

analyze_block_51 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_52 <- function(d) {
  sd(d$x1)
}

analyze_block_53 <- function(d) {
  sum(d$x1 > 1)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Print results for blocks 1-53
for (i in 1:53) {
  cat("Block", i, "\n")
  result <- get(paste0("analyze_block_", i))(d)
  print(result)
  cat("\n")
}
