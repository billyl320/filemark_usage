# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)

# 70/30 train/test split
n <- nrow(d)
train_idx <- sample(seq_len(n), size = floor(0.7 * n))
train_data <- d[train_idx, ]
test_data <- d[-train_idx, ]

model <- lm(mpg ~ wt + hp, data = train_data)

# Evaluate model
predictions <- predict(model, newdata = test_data)
test_rmse <- sqrt(mean((predictions - test_data$mpg)^2))

# Compute a baseline test RMSE using the training mean of the response
train_mean <- mean(train_data$mpg)
baseline_rmse <- sqrt(mean((train_mean - test_data$mpg)^2))

# Store the number of test observations
n_test <- nrow(test_data)
