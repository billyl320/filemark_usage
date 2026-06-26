# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
train_index <- sample(nrow(d), 0.7 * nrow(d))
test_index <- setdiff(1:nrow(d), train_index)
d_train <- d[train_index, ]
d_test <- d[test_index, ]

model <- lm(mpg ~ wt + hp, data = d_train)

# Predict on test set
predictions <- predict(model, newdata = d_test)

# Compute RMSE for model predictions
test_rmse <- sqrt(mean((predictions - d_test$mpg)^2))

# Baseline: mean of training-set response
baseline_mean <- mean(d_train$mpg)
baseline_predictions <- rep(baseline_mean, nrow(d_test))
baseline_rmse <- sqrt(mean((baseline_predictions - d_test$mpg)^2))

n_test <- nrow(d_test)

print(paste("Test RMSE (model):", test_rmse))
print(paste("Test RMSE (baseline):", baseline_rmse))
print(paste("Number of test-set observations:", n_test))
