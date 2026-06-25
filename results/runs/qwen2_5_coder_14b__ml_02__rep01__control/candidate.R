# Predict Volume and evaluate on held-out data
set.seed(1)
d <- trees

# Split data into train and test sets
n <- nrow(d)
train_indices <- sample(seq_len(n), size = 0.7 * n, replace = FALSE)
train_data <- d[train_indices, ]
test_data <- d[-train_indices, ]

# Fit model on training data
model <- lm(Volume ~ Girth + Height, data = train_data)

# Predict on test data
predictions <- predict(model, newdata = test_data)

# Calculate RMSE for the model
test_rmse <- sqrt(mean((predictions - test_data$Volume)^2))

# Compute baseline RMSE using the training mean of the response
train_mean_volume <- mean(train_data$Volume)
baseline_predictions <- rep(train_mean_volume, nrow(test_data))
baseline_rmse <- sqrt(mean((baseline_predictions - test_data$Volume)^2))

# Store the number of test observations
n_test <- nrow(test_data)

# Print results for verification
print(paste("Test RMSE:", test_rmse))
print(paste("Baseline RMSE:", baseline_rmse))
print(paste("Number of test observations:", n_test))
