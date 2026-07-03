# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)

# Split rows ~70% train / 30% test
n <- nrow(d)
train_idx <- sample(seq_len(n), size = round(0.7 * n))
train <- d[train_idx, ]
test <- d[-train_idx, ]

# Fit model on the TRAINING set only
model <- lm(mpg ~ wt + hp, data = train)

# Predict on the test set and compute held-out RMSE
preds <- predict(model, newdata = test)
test_rmse <- sqrt(mean((test$mpg - preds)^2))

# Baseline: predict the training-set mean of the response
baseline_pred <- mean(train$mpg)
baseline_rmse <- sqrt(mean((test$mpg - baseline_pred)^2))

# Number of test-set observations
n_test <- nrow(test)

cat("n_test:", n_test, "\n")
cat("test_rmse:", test_rmse, "\n")
cat("baseline_rmse:", baseline_rmse, "\n")
