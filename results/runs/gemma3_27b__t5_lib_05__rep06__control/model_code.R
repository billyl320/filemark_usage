# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n, mean = 5)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + 1*x2 + 0.5*x3 + rnorm(n, sd = 0.5)
  g <- sample(c("A", "B"), n, replace = TRUE)
  data.frame(y = y, x1 = x1, x2 = x2, x3 = x3, g = g)
}

analyze_block_1 <- function(d) {
  summary(d)
}

analyze_block_2 <- function(d) {
  cor(d[, c("x1", "x2", "x3", "y")])
}

analyze_block_3 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)
}

analyze_block_4 <- function(d) {
  table(d$g)
}

analyze_block_5 <- function(d) {
  boxplot(y ~ g, data = d)
}

analyze_block_6 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(model)
}

analyze_block_7 <- function(d) {
  d$x1x2 <- d$x1 * d$x2
  model <- lm(y ~ x1 + x2 + x1x2, data = d)
  summary(model)
}

analyze_block_8 <- function(d) {
  hist(d$x1, breaks = 20)
}

analyze_block_9 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_10 <- function(d) {
  qqnorm(d$y)
  qqline(d$y)
}

analyze_block_11 <- function(d) {
  model <- lm(y ~ x1, data = d)
  confint(model)
}

analyze_block_12 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  anova(model)
}

analyze_block_13 <- function(d) {
  pairs(d[, c("x1", "x2", "x3", "y")])
}

analyze_block_14 <- function(d) {
  library(ggplot2)
  ggplot(d, aes(x = x1, y = y)) + geom_point() + geom_smooth(method = "lm")
}

analyze_block_15 <- function(d) {
  d$x1sq <- d$x1^2
  model <- lm(y ~ x1 + x1sq, data = d)
  summary(model)
}

analyze_block_16 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  plot(model$residuals)
}

analyze_block_17 <- function(d) {
  library(car)
  vif(lm(y ~ x1 + x2 + x3, data = d))
}

analyze_block_18 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  plot(model)
}

analyze_block_19 <- function(d) {
  d$x1x3 <- d$x1 * d$x3
  model <- lm(y ~ x1 + x3 + x1x3, data = d)
  summary(model)
}

analyze_block_20 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(model)
}

analyze_block_21 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  coef(model)
}

analyze_block_22 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_23 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_24 <- function(d) {
  table(d$g)
}

analyze_block_25 <- function(d) {
  sd_x1 <- sd(d$x1)
  z_x1 <- d$x1 / sd_x1
  summary(z_x1)
}

analyze_block_26 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  prop
}

analyze_block_27 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_28 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_29 <- function(d) {
  table(d$g)
}

analyze_block_30 <- function(d) {
  sd_x1 <- sd(d$x1)
  z_x1 <- d$x1 / sd_x1
  summary(z_x1)
}

analyze_block_31 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  prop
}

analyze_block_32 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_33 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_34 <- function(d) {
  table(d$g)
}

analyze_block_35 <- function(d) {
  sd_x1 <- sd(d$x1)
  z_x1 <- d$x1 / sd_x1
  summary(z_x1)
}

analyze_block_36 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  prop
}

analyze_block_37 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_38 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_39 <- function(d) {
  table(d$g)
}

analyze_block_40 <- function(d) {
  sd_x1 <- sd(d$x1)
  z_x1 <- d$x1 / sd_x1
  summary(z_x1)
}

analyze_block_41 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  prop
}

analyze_block_42 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_43 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_44 <- function(d) {
  table(d$g)
}

analyze_block_45 <- function(d) {
  sd_x1 <- sd(d$x1)
  z_x1 <- d$x1 / sd_x1
  summary(z_x1)
}

analyze_block_46 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  prop
}

analyze_block_47 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_48 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_49 <- function(d) {
  table(d$g)
}

analyze_block_50 <- function(d) {
  sd_x1 <- sd(d$x1)
  z_x1 <- d$x1 / sd_x1
  summary(z_x1)
}

analyze_block_51 <- function(d) {
  cnt <- sum(d$x1 > 1)
  prop <- cnt / nrow(d)
  prop
}

analyze_block_52 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Print results for blocks 1-52
for (i in 1:52) {
  cat(paste("Block", i, "\n"))
  result <- get(paste0("analyze_block_", i))(d)
  print(result)
  cat("\n")
}
