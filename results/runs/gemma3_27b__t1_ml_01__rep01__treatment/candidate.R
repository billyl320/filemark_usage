# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
n <- nrow(d)
train_rows <- sample(1:n, size = floor(0.7 * n))
train_data <- d[train_rows, ]
test_data <- d[-train_rows, ]
n_test <- nrow(test_data)

model <- lm(mpg ~ wt + hp, data = train_data)
predictions <- predict(model, newdata = test_data)
test_rmse <- sqrt(mean((test_data$mpg - predictions)^2))

baseline_mean <- mean(train_data$mpg)
baseline_predictions <- rep(baseline_mean, n_test)
baseline_rmse <- sqrt(mean((test_data$mpg - baseline_predictions)^2))
