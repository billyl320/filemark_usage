# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
train_idx <- sample(nrow(d), 0.7 * nrow(d))
test_idx <- setdiff(1:nrow(d), train_idx)
d_train <- d[train_idx, ]
d_test <- d[test_idx, ]

model <- lm(mpg ~ wt + hp, data = d_train)

# Predict on the test set
predictions <- predict(model, newdata = d_test)

# Compute RMSE for model predictions
test_rmse <- sqrt(mean((predictions - d_test$mpg)^2))

# Baseline: use mean of training-set response as prediction
baseline_predictions <- rep(mean(d_train$mpg), nrow(d_test))
baseline_rmse <- sqrt(mean((baseline_predictions - d_test$mpg)^2))

n_test <- nrow(d_test)

cat("Test RMSE for model:", test_rmse, "\n")
cat("Baseline RMSE on test set:", baseline_rmse, "\n")
cat("Number of test-set observations:", n_test, "\n")
