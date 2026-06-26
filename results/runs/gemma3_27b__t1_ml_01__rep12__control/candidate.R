# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
n <- nrow(d)
train_index <- sample(1:n, 0.7*n)
train <- d[train_index, ]
test <- d[-train_index, ]
n_test <- nrow(test)

model <- lm(mpg ~ wt + hp, data = train)
predictions <- predict(model, newdata = test)
test_rmse <- sqrt(mean((test$mpg - predictions)^2))

baseline_mean <- mean(train$mpg)
baseline_predictions <- rep(baseline_mean, n_test)
baseline_rmse <- sqrt(mean((test$mpg - baseline_predictions)^2))
