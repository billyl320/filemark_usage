# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
n <- nrow(d)
train_idx <- sample(seq_len(n), size = floor(0.7 * n))
train <- d[train_idx, ]
test <- d[-train_idx, ]

# number of test-set observations
n_test <- nrow(test)

# fit model on the training set only
model <- lm(mpg ~ wt + hp, data = train)

# predict on the held-out test set and compute RMSE
preds <- predict(model, newdata = test)
test_rmse <- sqrt(mean((test$mpg - preds)^2))

# baseline: predict the training-set mean of the response
train_mean <- mean(train$mpg)
baseline_rmse <- sqrt(mean((test$mpg - train_mean)^2))
