# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
n <- nrow(d)
train_idx <- sample(1:n, 0.7*n)
train <- d[train_idx,]
test <- d[-train_idx,]
n_test <- nrow(test)

model <- lm(mpg ~ wt + hp, data = train)

# Baseline RMSE
mean_mpg_train <- mean(train$mpg)
baseline_predictions <- rep(mean_mpg_train, n_test)
baseline_rmse <- sqrt(mean((test$mpg - baseline_predictions)^2))

# Evaluate model
predictions <- predict(model, newdata = test)
test_rmse <- sqrt(mean((test$mpg - predictions)^2))
