# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)

# Split rows ~70% train / 30% test
n <- nrow(d)
train_idx <- sample(seq_len(n), size = floor(0.7 * n))
train <- d[train_idx, ]
test <- d[-train_idx, ]

# Number of test-set observations
n_test <- nrow(test)

# Fit model on the TRAINING set only
model <- lm(mpg ~ wt + hp, data = train)

# Predict on the test set and compute held-out RMSE
pred <- predict(model, newdata = test)
test_rmse <- sqrt(mean((test$mpg - pred)^2))

# Baseline RMSE: predict the training-set mean of the response
baseline_pred <- mean(train$mpg)
baseline_rmse <- sqrt(mean((test$mpg - baseline_pred)^2))
