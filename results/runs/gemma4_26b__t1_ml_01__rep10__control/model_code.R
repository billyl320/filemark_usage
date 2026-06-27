set.seed(1)
d <- mtcars
train_idx <- sample(seq_len(nrow(d)), size = floor(0.7 * nrow(d)))
train_data <- d[train_idx, ]
test_data <- d[-train_idx, ]

# Predict mpg and evaluate on held-out data
model <- lm(mpg ~ wt + hp, data = train_data)

# evaluation goes here
predictions <- predict(model, newdata = test_data)
test_rmse <- sqrt(mean((predictions - test_data$mpg)^2))

# Compute a baseline test RMSE using the training mean of the response
baseline_rmse <- sqrt(mean((mean(train_data$mpg) - test_data$mpg)^2))

# Store the number of test observations
n_test <- nrow(test_data)
