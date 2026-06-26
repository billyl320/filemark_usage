# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + 0.5*x2 + x3 + rnorm(n, sd = 0.5)
  x3[sample(1:n, 20)] <- NA
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  sd(d$x1)
}

analyze_block_2 <- function(d) {
  mean(d$x2)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
  summary(d$x3)
}

analyze_block_5 <- function(d) {
  table(is.na(d$x3))
}

analyze_block_6 <- function(d) {
  mean(d$y, na.rm = TRUE)
}

analyze_block_7 <- function(d) {
  sd(d$y)
}

analyze_block_8 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_9 <- function(d) {
  hist(d$x1)
}

analyze_block_10 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x2, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients[3, 1]
}

analyze_block_15 <- function(d) {
  m <- lm(y ~ x1 * x2, data = d)
  summary(m)$coefficients[4, 1]
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2 + x1:x2, data = d)
  summary(m)$coefficients[4, 1]
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  anova(m)
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[4, 1]
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  anova(m)
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  confint(m)
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = data.frame(x1 = 1, x2 = 1))
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m)
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  residuals(m)
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  qqnorm(residuals(m))
  qqline(residuals(m))
}

analyze_block_26 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rsq <- summary(m)$r.squared
  rsq
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  adj_rsq <- summary(m)$adj.r.squared
  adj_rsq
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  f_stat <- summary(m)$fstatistic[1]
  f_stat
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  p_value <- summary(m)$fstatistic[3]
  p_value
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  coef_est <- coef(m)
  coef_est[1]
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  coef_se <- summary(m)$coefficients[, 2]
  coef_se[1]
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  t_stat <- summary(m)$coefficients[, 3]
  t_stat[1]
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  p_val <- summary(m)$coefficients[, 4]
  p_val[1]
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  conf_int <- confint(m)
  conf_int[1, 1]
}

analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  pred_int <- predict(m, newdata = data.frame(x1 = 2, x2 = 3), interval = "confidence")
  pred_int[1]
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  pred_int <- predict(m, newdata = data.frame(x1 = 2, x2 = 3), interval = "prediction")
  pred_int[1]
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(fitted(m), residuals(m))
  abline(h = 0, col = "red")
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(d$x1, d$residuals)
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(d$x2, d$residuals)
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(d$fitted, d$residuals)
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  hist(d$residuals)
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  shapiro.test(d$residuals)
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  dwtest(m)
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 1)
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 2)
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 3)
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 4)
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 5)
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 6)
}

# ---- main ----
set.seed(123)
d <- make_data()

# ---- corrected blocks ----
analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  confint(m)
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)$coefficients[2, 1]
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)$coefficients[4, 1]
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  anova(m)
}
