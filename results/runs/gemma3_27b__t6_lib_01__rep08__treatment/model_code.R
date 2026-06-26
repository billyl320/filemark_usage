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
  d$x3[sample(1:n, 20)] <- NA
  return(d)
}

analyze_block_1 <- function(d) {
  summary(d)
}

analyze_block_2 <- function(d) {
  sd(d$y)
}

analyze_block_3 <- function(d) {
  cor(d$x1, d$y)
}

analyze_block_4 <- function(d) {
  plot(d$x1, d$y)
}

analyze_block_5 <- function(d) {
  hist(d$y, breaks = 20)
}

analyze_block_6 <- function(d) {
  boxplot(d$y ~ d$x1)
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
  plot(model$fitted.values, model$residuals)
}

analyze_block_13 <- function(d) {
  hist(model$residuals)
}

analyze_block_14 <- function(d) {
  qqnorm(model$residuals)
  qqline(model$residuals)
}

analyze_block_15 <- function(d) {
  d$x1_sq <- d$x1^2
  model2 <- lm(y ~ x1 + x2 + x3 + x4 + x1_sq, data = d)
  anova(model, model2)
}

analyze_block_16 <- function(d) {
  d$x1_x2 <- d$x1 * d$x2
  model3 <- lm(y ~ x1 + x2 + x3 + x4 + x1_sq + x1_x2, data = d)
  anova(model2, model3)
}

analyze_block_17 <- function(d) {
  set.seed(123)
  train_index <- sample(1:nrow(d), 0.8*nrow(d))
  train_data <- d[train_index, ]
  test_data <- d[-train_index, ]
  model_train <- lm(y ~ x1 + x2 + x3 + x4, data = train_data)
  predictions <- predict(model_train, newdata = test_data)
  mean((predictions - test_data$y)^2)
}

analyze_block_18 <- function(d) {
  set.seed(123)
  train_index <- sample(1:nrow(d), 0.8*nrow(d))
  train_data <- d[train_index, ]
  test_data <- d[-train_index, ]
  model_train <- lm(y ~ x1 + x2 + x3 + x4 + x1_sq, data = train_data)
  predictions <- predict(model_train, newdata = test_data)
  mean((predictions - test_data$y)^2)
}

analyze_block_19 <- function(d) {
  set.seed(123)
  train_index <- sample(1:nrow(d), 0.8*nrow(d))
  train_data <- d[train_index, ]
  test_data <- d[-train_index, ]
  model_train <- lm(y ~ x1 + x2 + x3 + x4 + x1_sq + x1_x2, data = train_data)
  predictions <- predict(model_train, newdata = test_data)
  mean((predictions - test_data$y)^2)
}

analyze_block_20 <- function(d) {
  library(caret)
  train_control <- trainControl(method = "cv", number = 10)
  model_cv <- train(y ~ x1 + x2 + x3 + x4, data = d, trControl = train_control)
  model_cv$results
}

analyze_block_21 <- function(d) {
  library(caret)
  train_control <- trainControl(method = "cv", number = 10)
  model_cv <- train(y ~ x1 + x2 + x3 + x4 + x1_sq, data = d, trControl = train_control)
  model_cv$results
}

analyze_block_22 <- function(d) {
  library(caret)
  train_control <- trainControl(method = "cv", number = 10)
  model_cv <- train(y ~ x1 + x2 + x3 + x4 + x1_sq + x1_x2, data = d, trControl = train_control)
  model_cv$results
}

analyze_block_23 <- function(d) {
  d$group <- cut(d$x1, breaks = 4, labels = c("Q1", "Q2", "Q3", "Q4"))
  aggregate(y ~ group, data = d, mean)
}

analyze_block_24 <- function(d) {
  boxplot(y ~ group, data = d)
}

analyze_block_25 <- function(d) {
  model_group <- lm(y ~ x1 + x2 + x3 + x4 + group, data = d)
  summary(model_group)$coefficients
}

analyze_block_26 <- function(d) {
  d$x1_abs <- abs(d$x1)
  model_abs <- lm(y ~ x1 + x2 + x3 + x4 + x1_abs, data = d)
  anova(model, model_abs)
}

analyze_block_27 <- function(d) {
  d$x1_log <- log(abs(d$x1) + 1)
  model_log <- lm(y ~ x1 + x2 + x3 + x4 + x1_log, data = d)
  anova(model, model_log)
}

analyze_block_28 <- function(d) {
  d$x2_abs <- abs(d$x2)
  model_abs2 <- lm(y ~ x1 + x2 + x3 + x4 + x2_abs, data = d)
  anova(model, model_abs2)
}

analyze_block_29 <- function(d) {
  d$x2_log <- log(abs(d$x2) + 1)
  model_log2 <- lm(y ~ x1 + x2 + x3 + x4 + x2_log, data = d)
  anova(model, model_log2)
}

analyze_block_30 <- function(d) {
  model_interaction <- lm(y ~ x1 * x2 + x3 + x4, data = d)
  summary(model_interaction)$coefficients
}

analyze_block_31 <- function(d) {
  model_interaction2 <- lm(y ~ x1 * x3 + x2 + x4, data = d)
  summary(model_interaction2)$coefficients
}

analyze_block_32 <- function(d) {
  model_interaction3 <- lm(y ~ x1 * x4 + x2 + x3, data = d)
  summary(model_interaction3)$coefficients
}

analyze_block_33 <- function(d) {
  d$x1_x2_interaction <- d$x1 * d$x2
  model_interaction4 <- lm(y ~ x1 + x2 + x3 + x4 + x1_x2_interaction, data = d)
  summary(model_interaction4)$coefficients
}

analyze_block_34 <- function(d) {
  d$x1_x3_interaction <- d$x1 * d$x3
  model_interaction5 <- lm(y ~ x1 + x2 + x3 + x4 + x1_x3_interaction, data = d)
  summary(model_interaction5)$coefficients
}

analyze_block_35 <- function(d) {
  d$x1_x4_interaction <- d$x1 * d$x4
  model_interaction6 <- lm(y ~ x1 + x2 + x3 + x4 + x1_x4_interaction, data = d)
  summary(model_interaction6)$coefficients
}

analyze_block_36 <- function(d) {
  library(MASS)
  model_robust <- rlm(y ~ x1 + x2 + x3 + x4, data = d)
  summary(model_robust)$coefficients
}

analyze_block_37 <- function(d) {
  library(nlme)
  model_lme <- lme(y ~ x1 + x2 + x3 + x4, random = ~1, data = d)
  summary(model_lme)$tTable
}

analyze_block_38 <- function(d) {
  library(gam)
  model_gam <- gam(y ~ s(x1) + s(x2) + s(x3) + s(x4), data = d)
  summary(model_gam)
}

analyze_block_39 <- function(d) {
  library(randomForest)
  model_rf <- randomForest(y ~ x1 + x2 + x3 + x4, data = d)
  importance(model_rf)
}

analyze_block_40 <- function(d) {
  library(gbm)
  model_gbm <- gbm(y ~ x1 + x2 + x3 + x4, data = d, n.trees = 100, shrinkage = 0.1, interaction.depth = 3)
  summary(model_gbm)
}

# ---- main ----
set.seed(123)
d <- make_data()

# Corrected code for analyze_block_11
model <- lm(y ~ x1 + x2 + x3 + x4, data = d)

# Corrected code for analyze_block_9
d$x3_imputed <- ifelse(is.na(d$x3), mean(d$x3, na.rm = TRUE), d$x3)

# Corrected code for analyze_block_1
analyze_block_1(d)

# Corrected code for analyze_block_3
cor(d$x1, d$y)

# Corrected code for analyze_block_7
mean(d$x3, na.rm = TRUE)

# Corrected code for analyze_block_23
d$group <- cut(d$x1, breaks = 4, labels = c("Q1", "Q2", "Q3", "Q4"))
aggregate(y ~ group, data = d, mean)

# Corrected code for analyze_block_11
analyze_block_11(d)

# Corrected code for analyze_block_17
analyze_block_17(d)

# Corrected code for analyze_block_18
analyze_block_18(d)

# Corrected code for analyze_block_19
analyze_block_19(d)
