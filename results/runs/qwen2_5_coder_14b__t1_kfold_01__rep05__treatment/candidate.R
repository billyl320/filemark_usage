# Cross-validated error for mtcars
d <- mtcars

# Set seed for reproducibility
set.seed(1)

# Define number of folds
k <- 5

# Create fold indices
fold_indices <- sample(rep(1:k, length.out = nrow(d)))

# Initialize vector to store RMSEs for each fold
fold_rmse <- numeric(k)

# Perform 5-fold cross-validation
for (i in 1:k) {
  # Split data into training and test sets
  train_data <- d[fold_indices != i, ]
  test_data <- d[fold_indices == i, ]
  
  # Build the model on the training data
  model <- lm(mpg ~ wt + hp, data = train_data)
  
  # Predict on the test data
  predictions <- predict(model, newdata = test_data)
  
  # Calculate RMSE for this fold
  rmse <- sqrt(mean((predictions - test_data$mpg)^2))
  fold_rmse[i] <- rmse
}

# Calculate overall cross-validated RMSE
cv_rmse <- mean(fold_rmse)

# Print results
print(paste("Per-fold RMSEs:", paste(round(fold_rmse, 3), collapse = ", ")))
print(paste("Overall CV RMSE:", round(cv_rmse, 3)))
