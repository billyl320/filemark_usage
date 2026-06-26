# Predict mpg and evaluate on held-out data
set.seed(1)
d <- mtcars
# Split data into train and test sets (70% for training, 30% for testing)
train_idx <- sample(nrow(d), 0.7*nrow(d))
test_idx <- setdiff(1:nrow(d), train_idx)
d_train <- d[train_idx, ]
d_test <- d[test_idx, ]

# Fit model on the training data
model <- lm(mpg ~ wt + hp, data = d_train)

# Compute predictions for test set and calculate RMSE
test_pred <- predict(model, newdata = d_test)
test_rmse <- sqrt(mean((test_pred - d_test$mpg)^2))
n_test <- nrow(d_test)

# Compute baseline test RMSE using the training mean of the response
baseline_mean <- mean(d_train$mpg)
baseline_rmse <- sqrt(mean((rep(baseline_mean, nrow(d_test)) - d_test$mpg)^2))

print(paste("Test RMSE for model: ", round(test_rmse, 4)))
print(paste("Baseline test RMSE: ", round(baseline_rmse, 4)))
