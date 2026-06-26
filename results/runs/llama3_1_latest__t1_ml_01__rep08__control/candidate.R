# Predict mpg and evaluate on held-out data
set.seed(1)
d <- mtcars
# Split into train (70%) and test (30%)
train_idx <- sample(nrow(d), 0.7 * nrow(d))
test_idx <- setdiff(1:nrow(d), train_idx)
d_train <- d[train_idx, ]
d_test <- d[test_idx, ]

model <- lm(mpg ~ wt + hp, data = d_train)

# Compute baseline test RMSE
baseline_rmse <- sqrt(mean((d_test$mpg - mean(d_train$mpg))^2))

# Fit model on train and compute test-set RMSE
test_pred <- predict(model, newdata = d_test)
test_rmse <- sqrt(mean((test_pred - d_test$mpg)^2))
n_test <- nrow(d_test)

print(paste("Test RMSE:", round(test_rmse, 3)))
print(paste("Baseline Test RMSE:", round(baseline_rmse, 3)))
