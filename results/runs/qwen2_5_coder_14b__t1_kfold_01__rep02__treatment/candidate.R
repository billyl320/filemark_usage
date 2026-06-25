# Cross-validated error for mtcars
d <- mtcars

# Set seed for reproducibility
set.seed(1)

# Number of folds
k <- 5

# Create fold indices
fold_indices <- sample(rep(1:k, length.out = nrow(d)))

# Initialize vector to store RMSEs for each fold
fold_rmse <- numeric(k)

# Perform 5-fold cross-validation
for (i in 1:k) {
  # Training data: all rows not in the current fold
  train_data <- d[fold_indices != i, ]
  
  # Test data: all rows in the current fold
  test_data <- d[fold_indices == i, ]
  
  # Build model on training data
  model <- lm(mpg ~ wt + hp, data = train_data)
  
  # Predict on test data
  predictions <- predict(model, newdata = test_data)
  
  # Calculate RMSE for the current fold
  rmse <- sqrt(mean((predictions - test_data$mpg)^2))
  
  # Store the RMSE for the current fold
  fold_rmse[i] <- rmse
}

# Calculate overall cross-validated RMSE
cv_rmse <- mean(fold_rmse)

# Print results
print(paste("Cross-validated RMSE:", cv_rmse))
