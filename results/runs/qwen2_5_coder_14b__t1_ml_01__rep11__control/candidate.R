# Predict mpg and evaluate on held-out data
set.seed(1)
d <- mtcars

# Split data into train and test sets (70/30)
train_indices <- sample(1:nrow(d), size = 0.7 * nrow(d))
train_data <- d[train_indices, ]
test_data <- d[-train_indices, ]

model <- lm(mpg ~ wt + hp, data = train_data)

# Predict on test set
predictions <- predict(model, newdata = test_data)

# Calculate test RMSE
test_rmse <- sqrt(mean((predictions - test_data$mpg)^2))

# Compute baseline test RMSE using the training mean of the response
baseline_predictions <- mean(train_data$mpg)
baseline_rmse <- sqrt(mean((baseline_predictions - test_data$mpg)^2))

# Store the number of test observations
n_test <- nrow(test_data)

# Print results
print(paste("Test RMSE:", test_rmse))
print(paste("Baseline RMSE:", baseline_rmse))
print(paste("Number of test observations:", n_test))
