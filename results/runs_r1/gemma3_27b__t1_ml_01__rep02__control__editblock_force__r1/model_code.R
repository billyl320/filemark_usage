# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
train_indices <- sample(1:nrow(d), 0.7 * nrow(d))
train_data <- d[train_indices, ]
test_data <- d[-train_indices, ]
n_test <- nrow(test_data)
model <- lm(mpg ~ wt + hp, data = train_data)
predictions <- predict(model, newdata = test_data)
test_rmse <- sqrt(mean((predictions - test_data$mpg)^2))
baseline_prediction <- mean(train_data$mpg)
baseline_rmse <- sqrt(mean((baseline_prediction - test_data$mpg)^2))
# evaluation goes here
