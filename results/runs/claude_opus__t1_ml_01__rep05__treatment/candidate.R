# Predict mpg and evaluate on held-out data
d <- mtcars

set.seed(1)
n <- nrow(d)
train_idx <- sample(seq_len(n), size = floor(0.7 * n))
train <- d[train_idx, ]
test <- d[-train_idx, ]

# Number of test-set observations
n_test <- nrow(test)

# Fit the model on the TRAINING set only
model <- lm(mpg ~ wt + hp, data = train)

# Predict on the held-out test set and compute RMSE
test_pred <- predict(model, newdata = test)
test_rmse <- sqrt(mean((test$mpg - test_pred)^2))

# Baseline: predict the training-set mean of the response for all test rows
baseline_pred <- mean(train$mpg)
baseline_rmse <- sqrt(mean((test$mpg - baseline_pred)^2))
