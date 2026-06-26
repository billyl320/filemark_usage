# Predict mpg and evaluate on held-out data
set.seed(1)
d <- mtcars
train_idx <- sample(nrow(d), 0.7 * nrow(d))
test_idx <- setdiff(1:nrow(d), train_idx)
d_train <- d[train_idx, ]
d_test <- d[test_idx, ]

model <- lm(mpg ~ wt + hp, data = d_train)

# Compute baseline test RMSE
baseline_rmse <- sqrt(mean((d_test$mpg - mean(d_train$mpg))^2))

# Fit model on train and compute test RMSE
predictions <- predict(model, newdata = d_test)
test_rmse <- sqrt(mean((d_test$mpg - predictions)^2))
n_test <- nrow(d_test)

print(paste("Test RMSE:", test_rmse))
print(paste("Baseline Test RMSE:", baseline_rmse))
print(paste("Number of test observations:", n_test))
