# Cross-validated error for mtcars
d <- mtcars

# Set seed for reproducibility
set.seed(1)

# Define the number of folds
k <- 5

# Calculate the size of each fold
fold_size <- nrow(d) %/% k

# Create a vector to store RMSEs for each fold
fold_rmse <- numeric(k)

# Perform 5-fold cross-validation
for (i in 1:k) {
  # Determine the indices for the test set
  test_indices <- ((i - 1) * fold_size + 1):(i * fold_size)
  
  # Create training and test sets
  train_set <- d[-test_indices, ]
  test_set <- d[test_indices, ]
  
  # Build the model on the training set
  model <- lm(mpg ~ wt + hp, data = train_set)
  
  # Predict on the test set
  predictions <- predict(model, newdata = test_set)
  
  # Calculate RMSE for the current fold
  rmse <- sqrt(mean((test_set$mpg - predictions)^2))
  
  # Store the RMSE for this fold
  fold_rmse[i] <- rmse
}

# Calculate the overall cross-validated RMSE
cv_rmse <- mean(fold_rmse)

# Print the results
print(paste("Per-fold RMSEs:", paste(round(fold_rmse, 2), collapse = ", ")))
print(paste("Overall CV RMSE:", round(cv_rmse, 2)))
