# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
train_index <- sample(nrow(d), 0.7 * nrow(d))
test_index <- setdiff(1:nrow(d), train_index)
d_train <- d[train_index, ]
d_test <- d[test_index, ]
model <- lm(mpg ~ wt + hp, data = d_train)
predictions <- predict(model, newdata = d_test)
rmse <- sqrt(mean((predictions - d_test$mpg)^2))
test_rmse <- rmse
baseline_predictions <- rep(mean(d_train$mpg), nrow(d_test))
baseline_rmse <- sqrt(mean((baseline_predictions - d_test$mpg)^2))
n_test <- nrow(d_test)
