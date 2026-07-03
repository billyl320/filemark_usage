# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)

# 70/30 train/test split
n <- nrow(d)
train_idx <- sample(seq_len(n), size = floor(0.70 * n))
train <- d[train_idx, ]
test <- d[-train_idx, ]

# number of test observations
n_test <- nrow(test)

# fit model on training data
model <- lm(mpg ~ wt + hp, data = train)

# test-set RMSE
pred <- predict(model, newdata = test)
test_rmse <- sqrt(mean((test$mpg - pred)^2))

# baseline test RMSE using the training mean of the response
baseline_pred <- mean(train$mpg)
baseline_rmse <- sqrt(mean((test$mpg - baseline_pred)^2))
