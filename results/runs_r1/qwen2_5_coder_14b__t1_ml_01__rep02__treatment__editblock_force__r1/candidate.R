# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
train_index <- sample(1:nrow(d), size = 0.7 * nrow(d))
train_data <- d[train_index, ]
test_data <- d[-train_index, ]

model <- lm(mpg ~ wt + hp, data = train_data)

predictions <- predict(model, newdata = test_data)
test_rmse <- sqrt(mean((test_data$mpg - predictions)^2))

baseline_predictions <- mean(train_data$mpg)
baseline_rmse <- sqrt(mean((test_data$mpg - baseline_predictions)^2))

n_test <- nrow(test_data)
