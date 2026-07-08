# ---- functions ----
make_data <- function() {
  n <- 200
  d <- data.frame(
    x1 = rnorm(n),
    x2 = rnorm(n),
    x3 = rnorm(n),
    x4 = rnorm(n),
    y = 2*x1 + x2 - 0.5*x3 + rnorm(n, sd = 0.5)
  )
  d$x3[sample(1:n, 20)] <- NA  # Introduce some missing values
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
  cor(d$x4, d$y)
}

analyze_block_7 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_8 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_9 <- function(d) {
  d$x3_imputed <- ifelse(is.na(d$x3), mean(d$x3, na.rm = TRUE), d$x3)
  cor(d$x3_imputed, d$y)
}

analyze_block_10 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  summary(model)$coefficients
}

analyze_block_11 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  anova(model)
}

analyze_block_12 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  plot(model$fitted.values, model$residuals)
  abline(h = 0, col = "red")
}

analyze_block_13 <- function(d) {
  hist(d$y)
}

analyze_block_14 <- function(d) {
  qqnorm(d$y)
  qqline(d$y)
}

analyze_block_15 <- function(d) {
  boxplot(d$y ~ d$x1)
}

analyze_block_16 <- function(d) {
  boxplot(d$y ~ d$x2)
}

analyze_block_17 <- function(d) {
  boxplot(d$y ~ d$x3)
}

analyze_block_18 <- function(d) {
  boxplot(d$y ~ d$x4)
}

analyze_block_19 <- function(d) {
  pairs(d[, c("x1", "x2", "x3", "x4", "y")])
}

analyze_block_20 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients
}

analyze_block_21 <- function(d) {
  model <- lm(y ~ x1 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_22 <- function(d) {
  model <- lm(y ~ x1 + x4, data = d)
  summary(model)$coefficients
}

analyze_block_23 <- function(d) {
  model <- lm(y ~ x2 + x3, data = d)
  summary(model)$coefficients
}

analyze_block_24 <- function(d) {
  model <- lm(y ~ x2 + x4, data = d)
  summary(model)$coefficients
}

analyze_block_25 <- function(d) {
  model <- lm(y ~ x3 + x4, data = d)
  summary(model)$coefficients
}

analyze_block_26 <- function(d) {
  model <- lm(y ~ x1, data = d)
  summary(model)$coefficients
}

analyze_block_27 <- function(d) {
  model <- lm(y ~ x2, data = d)
  summary(model)$coefficients
}

analyze_block_28 <- function(d) {
  model <- lm(y ~ x3, data = d)
  summary(model)$coefficients
}

analyze_block_29 <- function(d) {
  model <- lm(y ~ x4, data = d)
  summary(model)$coefficients
}

analyze_block_30 <- function(d) {
  model <- lm(y ~ x1 * x2, data = d)
  summary(model)$coefficients
}

analyze_block_31 <- function(d) {
  model <- lm(y ~ x1 * x3, data = d)
  summary(model)$coefficients
}

analyze_block_32 <- function(d) {
  model <- lm(y ~ x1 * x4, data = d)
  summary(model)$coefficients
}

analyze_block_33 <- function(d) {
  model <- lm(y ~ x2 * x3, data = d)
  summary(model)$coefficients
}

analyze_block_34 <- function(d) {
  model <- lm(y ~ x2 * x4, data = d)
  summary(model)$coefficients
}

analyze_block_35 <- function(d) {
  cnt <- sum(d$x1 > 1)
  cnt
}

analyze_block_36 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  confint(model)
}

analyze_block_37 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  predict(model, newdata = d[1:10, ], interval = "confidence")
}

analyze_block_38 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  residuals(model)
}

analyze_block_39 <- function(d) {
  d$x1_squared <- d$x1^2
  model <- lm(y ~ x1 + x1_squared, data = d)
  summary(model)$coefficients
}

analyze_block_40 <- function(d) {
  d$x2_squared <- d$x2^2
  model <- lm(y ~ x2 + x2_squared, data = d)
  summary(model)$coefficients
}

analyze_block_41 <- function(d) {
  d$x3_squared <- d$x3^2
  model <- lm(y ~ x3 + x3_squared, data = d)
  summary(model)$coefficients
}

analyze_block_42 <- function(d) {
  d$x4_squared <- d$x4^2
  model <- lm(y ~ x4 + x4_squared, data = d)
  summary(model)$coefficients
}

analyze_block_43 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  rsq <- summary(model)$r.squared
  rsq
}

analyze_block_44 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  adj_rsq <- summary(model)$adj.r.squared
  adj_rsq
}

analyze_block_45 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  f_statistic <- summary(model)$fstatistic
  f_statistic
}

analyze_block_46 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  p_value <- summary(model)$fstatistic["p-value"]
  p_value
}

analyze_block_47 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  plot(model$residuals)
}

analyze_block_48 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  plot(model$hatvalues)
}

analyze_block_49 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  plot(model$influence)
}

analyze_block_50 <- function(d) {
  gm <- lm(y ~ x1 + x2 + x3 + x4, data = d)
  gmd <- glht(gm, linfct = matrix(c(1, 1, 1, 1), nrow = 1))
  summary(gmd)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Apply the analysis functions
results <- list()
for (i in 1:50) {
  results[[i]] <- analyze_block_i(d)
}
