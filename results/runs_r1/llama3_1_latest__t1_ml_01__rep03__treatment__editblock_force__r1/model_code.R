set.seed(1)
d_train <- sample(nrow(d), floor(0.7 * nrow(d)))
d_test <- d[-d_train, ]
model <- lm(mpg ~ wt + hp, data = d[d_train, ])
test_pred <- predict(model, newdata = d[d_test, ])
test_rmse <- sqrt(mean((test_pred - d$d_test$mpg)^2))
baseline_pred <- mean(d$d_train$mpg)
baseline_rmse <- sqrt(mean((rep(baseline_pred, nrow(d_test)) - d$d_test$mpg)^2))
n_test <- nrow(d_test)

model <- lm(mpg ~ wt + hp, data = d[d_train, ])
test_pred <- predict(model, newdata = d[d_test, ])
test_rmse <- sqrt(mean((test_pred - d[d_test, ]$mpg)^2))

baseline_pred <- mean(d$d_train$mpg)
baseline_rmse <- sqrt(mean((rep(baseline_pred, nrow(d_test)) - d[d_test, ]$mpg)^2))
n_test <- nrow(d_test)

# Predict mpg and evaluate on held-out data
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
test_rmse <- sqrt(mean((predict(model, newdata = d[d_train, ]) - d[d_test, ]$mpg)^2))
baseline_pred <- mean(d$d_train$mpg)
baseline_rmse <- sqrt(mean((rep(baseline_pred, nrow(d_test)) - d[d_test, ]$mpg)^2))
n_test <- nrow(d_test)

# Predict mpg and evaluate on held-out data
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
test_rmse <- sqrt(mean((predict(model, newdata = d[d_train, ]) - d[d_test, ]$mpg)^2))
baseline_pred <- mean(d$d_train$mpg)
baseline_rmse <- sqrt(mean((rep(baseline_pred, nrow(d_test)) - d[d_test, ]$mpg)^2))
n_test <- nrow(d_test)

# Predict mpg and evaluate on held-out data
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
test_rmse <- sqrt(mean((predict(model, newdata = d[d_train, ]) - d[d_test, ]$mpg)^2))
baseline_pred <- mean(d$d_train$mpg)
baseline_rmse <- sqrt(mean((rep(baseline_pred, nrow(d_test)) - d[d_test, ]$mpg)^2))
n_test <- nrow(d_test)
