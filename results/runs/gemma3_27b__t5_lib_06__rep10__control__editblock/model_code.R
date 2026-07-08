# ---- functions ----
make_data <- function() {
  set.seed(42)
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n, mean = 5)
  x3[sample(1:n, 20)] <- NA
  g <- sample(c("A", "B", "C"), n, replace = TRUE)
  y <- 2*x1 + 0.5*x2 + rnorm(n)
  data.frame(x1, x2, x3, g, y)
}

analyze_block_1 <- function(d) {
  summary(d$x1)
}

analyze_block_2 <- function(d) {
  sd(d$x1)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
  table(d$g)
}

analyze_block_5 <- function(d) {
  mean(d$y)
}

analyze_block_6 <- function(d) {
  median(d$y)
}

analyze_block_7 <- function(d) {
  quantile(d$y, probs = c(0.25, 0.75))
}

analyze_block_8 <- function(d) {
  hist(d$x1, breaks = 10)
}

analyze_block_9 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_10 <- function(d) {
  boxplot(d$y ~ d$g)
}

analyze_block_11 <- function(d) {
  model <- lm(y ~ x1, data = d)
  summary(model)
}

analyze_block_12 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)
}

analyze_block_13 <- function(d) {
  model <- lm(y ~ x1 * x2, data = d)
  summary(model)
}

analyze_block_14 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)
}

analyze_block_15 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(model)
}

analyze_block_16 <- function(d) {
  d$x1_sq <- d$x1^2
  model <- lm(y ~ x1 + x1_sq, data = d)
  summary(model)
}

analyze_block_17 <- function(d) {
  d$x1_x2 <- d$x1 * d$x2
  model <- lm(y ~ x1 + x2 + x1_x2, data = d)
  summary(model)
}

analyze_block_18 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  anova(model)
}

analyze_block_19 <- function(d) {
  pairs(d[, c("x1", "x2", "y")])
}

analyze_block_20 <- function(d) {
  plot(d$x1, d$x2)
}

analyze_block_21 <- function(d) {
  model <- lm(y ~ x1, data = d)
  predict(model, newdata = data.frame(x1 = c(0, 1, 2)))
}

analyze_block_22 <- function(d) {
  mean(d$x3, na.rm = TRUE)
}

analyze_block_23 <- function(d) {
  sum(is.na(d$x3))
}

analyze_block_24 <- function(d) {
  d_no_na <- d[!is.na(d$x3), ]
  mean(d_no_na$x3)
}

analyze_block_25 <- function(d) {
  tapply(d$y, d$g, mean)
}

analyze_block_26 <- function(d) {
  aggregate(y ~ g, data = d, FUN = mean)
}

analyze_block_27 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  coef(model)
}

analyze_block_28 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  residuals(model)
}

analyze_block_29 <- function(d) {
  plot(residuals(lm(y ~ x1 + x2, data = d)))
}

analyze_block_30 <- function(d) {
  hist(residuals(lm(y ~ x1 + x2, data = d)))
}

analyze_block_31 <- function(d) {
  summary(lm(y ~ x1 + x2, data = d))
}

analyze_block_32 <- function(d) {
  # Count observations with x1 > 1
  sum(d$x1 > 1)
}

analyze_block_33 <- function(d) {
  # Compute group means of y by g
  tapply(d$y, d$g, mean)
}

analyze_block_34 <- function(d) {
  # Compute the mean of x3 with na.rm = TRUE
  mean(d$x3, na.rm = TRUE)
}

analyze_block_35 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  confint(model)
}

analyze_block_36 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  predict(model, newdata = data.frame(x1 = 1, x2 = 2), interval = "confidence")
}

analyze_block_37 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  rsq <- summary(model)$r.squared
  rsq
}

analyze_block_38 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  fstat <- summary(model)$fstatistic
  fstat
}

analyze_block_39 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  pvalue <- summary(model)$coefficients[, "Pr(>|t|)"]
  pvalue
}

analyze_block_40 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  plot(model$fitted.values, model$residuals)
  abline(h = 0, col = "red")
}

analyze_block_41 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  qqnorm(model$residuals)
  qqline(model$residuals)
}

analyze_block_42 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  shapiro.test(model$residuals)
}

analyze_block_43 <- function(d) {
  d$x1_x2 <- d$x1 * d$x2
  model <- lm(y ~ x1 + x2 + x1_x2, data = d)
  summary(model)
}

analyze_block_44 <- function(d) {
  d$x1_sq <- d$x1^2
  model <- lm(y ~ x1 + x2 + x1_sq, data = d)
  summary(model)
}

analyze_block_45 <- function(d) {
  d$x2_sq <- d$x2^2
  model <- lm(y ~ x1 + x2 + x2_sq, data = d)
  summary(model)
}

analyze_block_46 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  anova(model)
}

analyze_block_47 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  anova(model)
}

analyze_block_48 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  anova(model)
}

analyze_block_49 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  summary(model)
}

analyze_block_50 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + g, data = d)
  plot(model)
}

# ---- main ----
data <- make_data()

# Analyze blocks 1-34
results <- list()
for (i in 1:34) {
  results[[i]] <- get(paste0("analyze_block_", i))(data)
}

# Analyze blocks 35-50
for (i in 35:50) {
  results[[i]] <- get(paste0("analyze_block_", i))(data)
}

# Print results
for (i in 1:length(results)) {
  cat("Block", i, ":\n")
  print(results[[i]])
  cat("\n")
}
