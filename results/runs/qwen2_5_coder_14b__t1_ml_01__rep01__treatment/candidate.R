# Predict mpg and evaluate on held-out data

# Set seed for reproducibility
set.seed(1)

# Load dataset
d <- mtcars

# Split the data into training and testing sets (70% train, 30% test)
n <- nrow(d)
train_indices <- sample(n, size = round(0.7 * n))
train_data <- d[train_indices, ]
test_data <- d[-train_indices, ]

# Fit the model on the training set
model <- lm(mpg ~ wt + hp, data = train_data)

# Predict on the test set
predictions <- predict(model, newdata = test_data)

# Calculate RMSE for the model predictions
test_rmse <- sqrt(mean((test_data$mpg - predictions)^2))

# Calculate baseline RMSE by predicting the mean of the training set response
train_mean_mpg <- mean(train_data$mpg)
baseline_predictions <- rep(train_mean_mpg, nrow(test_data))
baseline_rmse <- sqrt(mean((test_data$mpg - baseline_predictions)^2))

# Store the number of test-set observations
n_test <- nrow(test_data)

# Print results
print(paste("Test RMSE:", test_rmse))
print(paste("Baseline RMSE:", baseline_rmse))
print(paste("Number of test observations:", n_test))
