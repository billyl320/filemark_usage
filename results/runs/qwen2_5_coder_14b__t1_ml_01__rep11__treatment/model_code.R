# Predict mpg and evaluate on held-out data
d <- mtcars

# Set seed for reproducibility
set.seed(1)

# Split the data into training and testing sets (70% train, 30% test)
n <- nrow(d)
train_indices <- sample(1:n, size = round(0.7 * n), replace = FALSE)
train_data <- d[train_indices, ]
test_data <- d[-train_indices, ]

# Fit the model on the training set
model <- lm(mpg ~ wt + hp, data = train_data)

# Predict on the test set
predictions <- predict(model, newdata = test_data)

# Calculate RMSE for the model predictions
test_rmse <- sqrt(mean((predictions - test_data$mpg)^2))

# Calculate baseline RMSE (predicting the mean of the training set response)
train_mean_mpg <- mean(train_data$mpg)
baseline_predictions <- rep(train_mean_mpg, nrow(test_data))
baseline_rmse <- sqrt(mean((baseline_predictions - test_data$mpg)^2))

# Store the number of test-set observations
n_test <- nrow(test_data)

# Print results
cat("Test RMSE:", test_rmse, "\n")
cat("Baseline RMSE:", baseline_rmse, "\n")
cat("Number of test set observations:", n_test, "\n")
