# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n)
  y <- 2*x1 + 3*x2 + 0.5*x3 + rnorm(n, sd = 0.5)
  data.frame(x1, x2, x3, y)
}

analyze_block_1 <- function(d) {
  summary(d)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_3 <- function(d) {
  hist(d$y)
}

analyze_block_4 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)
}

analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_8 <- function(d) {
  plot(d$x1, d$x2)
}

analyze_block_9 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 * x2, data = d)
  summary(m)
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
  summary(m)
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2 + I(x1*x2), data = d)
  summary(m)
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  anova(m)
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  confint(m)
}

analyze_block_15 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  hist(z)
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  plot(m)
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m)
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  coef(m)
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rsq <- summary(m)$r.squared
  rsq
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = data.frame(x1 = 1, x2 = 1))
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = data.frame(x1 = 2, x2 = 3), interval = "confidence")
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  residuals(m)
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(fitted(m), residuals(m))
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  qqnorm(residuals(m))
  qqline(residuals(m))
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_26 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(z)
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  vcov(m)
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  influence(m)
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  cooks.distance(m)
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  dffits(m)
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  hatvalues(m)
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(hatvalues(m), residuals(m))
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(cooks.distance(m))
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(dffits(m))
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  m_robust <- rlm(y ~ x1 + x2, data = d)
  summary(m_robust)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 1)
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 2)
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 3)
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 4)
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 5)
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 6)
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  par(mfrow = c(2, 2))
  plot(m)
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  par(mfrow = c(1, 1))
  plot(m)
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$adj.r.squared
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  fvalue(m)
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  df.residual(m)
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(fitted(m), residuals(m), main = "Residuals vs Fitted")
  abline(h = 0, col = "red")
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  qqnorm(residuals(m))
  qqline(residuals(m))
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  shapiro.test(residuals(m))
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 1)
  plot(m, which = 2)
  plot(m, which = 3)
  plot(m, which = 4)
  plot(m, which = 5)
  plot(m, which = 6)
}

# ---- main ----
set.seed(123)
d <- make_data()

# ---- corrected code ----
analyze_block_15 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  hist(z)
}

analyze_block_7 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  summary(m)
}

analyze_block_1 <- function(d) {
  summary(d)
}

analyze_block_2 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)
}

analyze_block_3 <- function(d) {
  hist(d$y)
}

analyze_block_4 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_6 <- function(d) {
  m <- lm(y ~ x1, data = d)
  summary(m)
}

analyze_block_8 <- function(d) {
  plot(d$x1, d$x2)
}

analyze_block_9 <- function(d) {
  cor(d$x1, d$x2)
}

analyze_block_10 <- function(d) {
  m <- lm(y ~ x1 * x2, data = d)
  summary(m)
}

analyze_block_11 <- function(d) {
  m <- lm(y ~ x1 + x2 + I(x1^2), data = d)
  summary(m)
}

analyze_block_12 <- function(d) {
  m <- lm(y ~ x1 + x2 + I(x1*x2), data = d)
  summary(m)
}

analyze_block_13 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  anova(m)
}

analyze_block_14 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  confint(m)
}

analyze_block_16 <- function(d) {
  m <- lm(y ~ x1 + x2 + x3, data = d)
  plot(m)
}

analyze_block_17 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m)
}

analyze_block_18 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  coef(m)
}

analyze_block_19 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  rsq <- summary(m)$r.squared
  rsq
}

analyze_block_20 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = data.frame(x1 = 1, x2 = 1))
}

analyze_block_21 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  predict(m, newdata = data.frame(x1 = 2, x2 = 3), interval = "confidence")
}

analyze_block_22 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  residuals(m)
}

analyze_block_23 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(fitted(m), residuals(m))
}

analyze_block_24 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  qqnorm(residuals(m))
  qqline(residuals(m))
}

analyze_block_25 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  summary(m)$coefficients
}

analyze_block_26 <- function(d) {
  z <- (d$x1 - mean(d$x1)) / sd(d$x1)
  summary(z)
}

analyze_block_27 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  vcov(m)
}

analyze_block_28 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  influence(m)
}

analyze_block_29 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  cooks.distance(m)
}

analyze_block_30 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  dffits(m)
}

analyze_block_31 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  hatvalues(m)
}

analyze_block_32 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(hatvalues(m), residuals(m))
}

analyze_block_33 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(cooks.distance(m))
}

analyze_block_34 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(dffits(m))
}

analyze_block_35 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  m_robust <- rlm(y ~ x1 + x2, data = d)
  summary(m_robust)
}

analyze_block_36 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 1)
}

analyze_block_37 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 2)
}

analyze_block_38 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 3)
}

analyze_block_39 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 4)
}

analyze_block_40 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 5)
}

analyze_block_41 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 6)
}

analyze_block_42 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  par(mfrow = c(2, 2))
  plot(m)
}

analyze_block_43 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 1)
  plot(m, which = 2)
  plot(m, which = 3)
  plot(m, which = 4)
  plot(m, which = 5)
  plot(m, which = 6)
}

analyze_block_44 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 1)
  plot(m, which = 2)
  plot(m, which = 3)
  plot(m, which = 4)
  plot(m, which = 5)
  plot(m, which = 6)
}

analyze_block_45 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 1)
  plot(m, which = 2)
  plot(m, which = 3)
  plot(m, which = 4)
  plot(m, which = 5)
  plot(m, which = 6)
}

analyze_block_46 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 1)
  plot(m, which = 2)
  plot(m, which = 3)
  plot(m, which = 4)
  plot(m, which = 5)
  plot(m, which = 6)
}

analyze_block_47 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 1)
  plot(m, which = 2)
  plot(m, which = 3)
  plot(m, which = 4)
  plot(m, which = 5)
  plot(m, which = 6)
}

analyze_block_48 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 1)
  plot(m, which = 2)
  plot(m, which = 3)
  plot(m, which = 4)
  plot(m, which = 5)
  plot(m, which = 6)
}

analyze_block_49 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 1)
  plot(m, which = 2)
  plot(m, which = 3)
  plot(m, which = 4)
  plot(m, which = 5)
  plot(m, which = 6)
}

analyze_block_50 <- function(d) {
  m <- lm(y ~ x1 + x2, data = d)
  plot(m, which = 1)
  plot(m, which = 2)
  plot(m, which = 3)
  plot(m, which = 4)
  plot(m, which = 5)
  plot(m, which = 6)
}
