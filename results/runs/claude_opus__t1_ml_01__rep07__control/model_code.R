# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)

# 70/30 train/test split
n <- nrow(d)
train_idx <- sample(seq_len(n), size = floor(0.7 * n))
train <- d[train_idx, ]
test <- d[-train_idx, ]

# Number of test observations
n_test <- nrow(test)

# Fit model on training data
model <- lm(mpg ~ wt + hp, data = train)

# Test-set RMSE
pred <- predict(model, newdata = test)
test_rmse <- sqrt(mean((test$mpg - pred)^2))

# Baseline test RMSE using the training mean of the response
train_mean <- mean(train$mpg)
baseline_rmse <- sqrt(mean((test$mpg - train_mean)^2))
