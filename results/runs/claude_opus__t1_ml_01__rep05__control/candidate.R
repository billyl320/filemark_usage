# Predict mpg and evaluate on held-out data
d <- mtcars

set.seed(1)
n <- nrow(d)
train_idx <- sample(seq_len(n), size = floor(0.7 * n))
train <- d[train_idx, ]
test <- d[-train_idx, ]

# Number of test observations
n_test <- nrow(test)

# Fit model on training data
model <- lm(mpg ~ wt + hp, data = train)

# Test-set RMSE from the fitted model
preds <- predict(model, newdata = test)
test_rmse <- sqrt(mean((test$mpg - preds)^2))

# Baseline test RMSE using the training mean of the response
baseline_pred <- mean(train$mpg)
baseline_rmse <- sqrt(mean((test$mpg - baseline_pred)^2))

# Report results
cat("n_test:", n_test, "\n")
cat("test_rmse:", test_rmse, "\n")
cat("baseline_rmse:", baseline_rmse, "\n")
