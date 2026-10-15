>>>>>>> model_fit
model <- lm(mpg ~ wt + hp, data = d)
set.seed(1)
train_index <- sample(nrow(d), 0.7 * nrow(d))
test_index <- setdiff(1:nrow(d), train_index)
d_train <- d[train_index, ]
d_test <- d[test_index, ]
model <- lm(mpg ~ wt + hp, data = d_train)
predictions <- predict(model, newdata = d_test)
rmse_test <- sqrt(mean((d_test$mpg - predictions)^2))
test_rmse <<- rmse_test
baseline_predictions <- rep(mean(d_train$mpg), nrow(d_test))
baseline_rmse <- sqrt(mean((d_test$mpg - baseline_predictions)^2))
baseline_rmse <<- baseline_rmse
n_test <<- nrow(d_test)
