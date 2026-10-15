# Predict mpg and evaluate on held-out data
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
# evaluation goes here
set.seed(1)
train_rows <- sample(1:nrow(d), size = floor(0.7 * nrow(d)))
train_data <- d[train_rows, ]
test_data <- d[-train_rows, ]
model <- lm(mpg ~ wt + hp, data = train_data)
predictions <- predict(model, newdata = test_data)
test_rmse <- sqrt(mean((test_data$mpg - predictions)^2))
baseline_mean <- mean(train_data$mpg)
baseline_predictions <- rep(baseline_mean, nrow(test_data))
baseline_rmse <- sqrt(mean((test_data$mpg - baseline_predictions)^2))
n_test <- nrow(test_data)
