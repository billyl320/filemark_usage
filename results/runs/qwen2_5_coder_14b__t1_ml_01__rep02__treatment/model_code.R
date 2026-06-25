# Predict mpg and evaluate on held-out data
set.seed(1)
d <- mtcars

# Split data into training and testing sets
train_indices <- sample(seq_len(nrow(d)), size = 0.7 * nrow(d))
train_data <- d[train_indices, ]
test_data <- d[-train_indices, ]

# Fit the model on the training set
model <- lm(mpg ~ wt + hp, data = train_data)

# Predict on the test set
predictions <- predict(model, newdata = test_data)

# Calculate RMSE for the model predictions
test_rmse <- sqrt(mean((test_data$mpg - predictions)^2))

# Calculate baseline RMSE (predicting the mean of the training set)
train_mean_mpg <- mean(train_data$mpg)
baseline_predictions <- rep(train_mean_mpg, nrow(test_data))
baseline_rmse <- sqrt(mean((test_data$mpg - baseline_predictions)^2))

# Store the number of test-set observations
n_test <- nrow(test_data)

# Print results
cat("Test RMSE:", test_rmse, "\n")
cat("Baseline RMSE:", baseline_rmse, "\n")
cat("Number of test observations:", n_test, "\n")
