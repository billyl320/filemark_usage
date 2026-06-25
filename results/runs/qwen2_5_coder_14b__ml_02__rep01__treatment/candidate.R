# Predict Volume and evaluate on held-out data

# Set seed for reproducibility
set.seed(1)

# Load data
d <- trees

# Split data into training and testing sets (70% train, 30% test)
n <- nrow(d)
train_indices <- sample(seq_len(n), size = ceiling(0.7 * n))
train_data <- d[train_indices, ]
test_data <- d[-train_indices, ]

# Fit model on the training set
model <- lm(Volume ~ Girth + Height, data = train_data)

# Predict on the test set
predictions <- predict(model, newdata = test_data)

# Calculate RMSE for the model predictions
test_rmse <- sqrt(mean((predictions - test_data$Volume)^2))

# Calculate baseline RMSE (predicting the training-set mean of the response)
baseline_predictions <- mean(train_data$Volume)
baseline_rmse <- sqrt(mean((baseline_predictions - test_data$Volume)^2))

# Store the number of test-set observations
n_test <- nrow(test_data)

# Print results for verification
print(paste("Test RMSE:", test_rmse))
print(paste("Baseline RMSE:", baseline_rmse))
print(paste("Number of test observations:", n_test))
