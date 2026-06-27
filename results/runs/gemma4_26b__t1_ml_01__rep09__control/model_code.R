set.seed(1)
d <- mtcars

# 70/30 train/test split
n <- nrow(d)
train_indices <- sample(seq_len(n), size = floor(0.7 * n))
train_data <- d[train_indices, ]
test_data <- d[-train_indices, ]

# Fit model on train
model <- lm(mpg ~ wt + hp, data = train_data)

# Evaluate on test set
predictions <- predict(model, newdata = test_data)
test_rmse <- sqrt(mean((test_data$mpg - predictions)^2))

# Compute baseline test RMSE using the training mean of the response
train_mean <- mean(train_data$mpg)
baseline_rmse <- sqrt(mean((test_data$mpg - train_mean)^2))

# Store the number of test observations
n_test <- nrow(test_data)
