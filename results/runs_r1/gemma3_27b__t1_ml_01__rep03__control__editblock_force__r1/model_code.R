# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
train_idx <- sample(1:nrow(d), 0.7 * nrow(d))
train <- d[train_idx, ]
test <- d[-train_idx, ]
n_test <- nrow(test)
model <- lm(mpg ~ wt + hp, data = train)
predictions <- predict(model, newdata = test)
test_rmse <- sqrt(mean((test$mpg - predictions)^2))
baseline_mean <- mean(train$mpg)
baseline_predictions <- rep(baseline_mean, nrow(test))
baseline_rmse <- sqrt(mean((test$mpg - baseline_predictions)^2))
# evaluation goes here
