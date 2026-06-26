# ---- functions ----
make_data <- function() {
  n <- 100
  x1 <- rnorm(n)
  x2 <- rnorm(n)
  x3 <- rnorm(n, mean = 5)
  x3[sample(1:n, 20)] <- NA
  y <- 2*x1 + 1*x2 + 0.5*x3 + rnorm(n)
  g <- sample(c("A", "B"), n, replace = TRUE)
  data.frame(y = y, x1 = x1, x2 = x2, x3 = x3, g = g)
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
  cor(d$x3, d$y, use = "complete.obs")
}

analyze_block_6 <- function(d) {
  model <- lm(y ~ x1, data = d)
  summary(model)$coefficients[2, 1]
}

analyze_block_7 <- function(d) {
  model <- lm(y ~ x2, data = d)
  summary(model)$coefficients[2, 1]
}

analyze_block_8 <- function(d) {
  model <- lm(y ~ x3, data = d)
  summary(model)$coefficients[2, 1]
}

analyze_block_9 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$coefficients[2, 1]
}

analyze_block_10 <- function(d) {
  model <- lm(y ~ x1 + x3, data = d)
  summary(model)$coefficients[2, 1]
}

analyze_block_11 <- function(d) {
  model <- lm(y ~ x2 + x3, data = d)
  summary(model)$coefficients[2, 1]
}

analyze_block_12 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)$coefficients[2, 1]
}

analyze_block_13 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)$coefficients[3, 1]
}

analyze_block_14 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)$coefficients[4, 1]
}

analyze_block_15 <- function(d) {
  model <- lm(y ~ x1 * x2, data = d)
  summary(model)$coefficients[3, 1]
}

analyze_block_16 <- function(d) {
  model <- lm(y ~ x1 * x3, data = d)
  summary(model)$coefficients[3, 1]
}

analyze_block_17 <- function(d) {
  model <- lm(y ~ x2 * x3, data = d)
  summary(model)$coefficients[3, 1]
}

analyze_block_18 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x2, data = d)
  summary(model)$coefficients[4, 1]
}

analyze_block_19 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x3, data = d)
  summary(model)$coefficients[4, 1]
}

analyze_block_20 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x2:x3, data = d)
  summary(model)$coefficients[4, 1]
}

analyze_block_21 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3 + x1:x2:x3, data = d)
  summary(model)$coefficients[5, 1]
}

analyze_block_22 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  summary(model)$r.squared
}

analyze_block_23 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)$r.squared
}

analyze_block_24 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)$adj.r.squared
}

analyze_block_25 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  anova(model)
}

analyze_block_26 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  anova(model)
}

analyze_block_27 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)$residuals[1]
}

analyze_block_28 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)$residuals[10]
}

analyze_block_29 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  plot(model$fitted.values, model$residuals)
}

analyze_block_30 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  qqnorm(model$residuals)
  qqline(model$residuals)
}

analyze_block_31 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  hist(model$residuals)
}

analyze_block_32 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  confint(model)[1, ]
}

analyze_block_33 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  confint(model)[1, ]
}

analyze_block_34 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  confint(model)[2, ]
}

analyze_block_35 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  confint(model)[3, ]
}

analyze_block_36 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  predict(model, newdata = data.frame(x1 = 0, x2 = 0, x3 = 0))
}

analyze_block_37 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  predict(model, newdata = data.frame(x1 = 1, x2 = 1, x3 = 1))
}

analyze_block_38 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  predict(model, newdata = data.frame(x1 = 0, x2 = 0, x3 = 0), interval = "confidence")
}

analyze_block_39 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  predict(model, newdata = data.frame(x1 = 1, x2 = 1, x3 = 1), interval = "confidence")
}

analyze_block_40 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  predict(model, newdata = data.frame(x1 = 0, x2 = 0, x3 = 0), interval = "prediction")
}

analyze_block_41 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  predict(model, newdata = data.frame(x1 = 1, x2 = 1, x3 = 1), interval = "prediction")
}

analyze_block_42 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)$df.residual
}

analyze_block_43 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)$sigma
}

analyze_block_44 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)$fstatistic[1]
}

analyze_block_45 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)$fstatistic[2]
}

analyze_block_46 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  summary(model)$fstatistic[3]
}

analyze_block_47 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  plot(d$x1, d$y, col = d$g)
}

analyze_block_48 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  plot(d$x2, d$y, col = d$g)
}

analyze_block_49 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  plot(d$x3, d$y, col = d$g)
}

analyze_block_50 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  boxplot(y ~ g, data = d)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Apply the requested changes to analyze_block_48, analyze_block_49, and analyze_block_50
analyze_block_48 <- function(d) {
  model <- lm(y ~ x1 + x2, data = d)
  plot(d$x2, d$y, col = d$g)
}

analyze_block_49 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  plot(d$x3, d$y, col = d$g)
}

analyze_block_50 <- function(d) {
  model <- lm(y ~ x1 + x2 + x3, data = d)
  boxplot(y ~ g, data = d)
}

# Run all analysis blocks
results <- list()
for (i in 1:50) {
  results[[i]] <- get(paste0("analyze_block_", i))(d)
}

# Print the results (optional)
# for (i in 1:50) {
#   print(paste0("Block ", i, ": "))
#   print(results[[i]])
# }
