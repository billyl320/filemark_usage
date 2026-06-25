# Predict mpg and evaluate on held-out data
d <- mtcars

# Set seed for reproducibility
set.seed(1)

# Create a 70/30 train/test split
n <- nrow(d)
train_indices <- sample(seq_len(n), size = floor(0.7 * n))
train_data <- d[train_indices, ]
test_data <- d[-train_indices, ]

# Fit the model on the training data
model <- lm(mpg ~ wt + hp, data = train_data)

# Predict on the test data
predictions <- predict(model, newdata = test_data)

# Calculate the test RMSE
test_rmse <- sqrt(mean((test_data$mpg - predictions)^2))

# Compute the baseline test RMSE using the training mean of the response
train_mean_mpg <- mean(train_data$mpg)
baseline_predictions <- rep(train_mean_mpg, nrow(test_data))
baseline_rmse <- sqrt(mean((test_data$mpg - baseline_predictions)^2))

# Store the number of test observations
n_test <- nrow(test_data)

# Print results
cat("Test RMSE:", test_rmse, "\n")
cat("Baseline RMSE:", baseline_rmse, "\n")
cat("Number of test observations:", n_test, "\n")
