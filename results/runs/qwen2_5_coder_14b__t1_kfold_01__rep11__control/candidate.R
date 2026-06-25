# Cross-validated error for mtcars
d <- mtcars

# Set seed for reproducibility
set.seed(1)

# Number of folds
k <- 5

# Initialize vector to store fold RMSEs
fold_rmse <- numeric(k)

# Perform 5-fold cross-validation
for (i in 1:k) {
  # Create training and test indices
  fold_indices <- sample(1:nrow(d), nrow(d), replace = FALSE)
  train_indices <- fold_indices[1:floor((k-i+1)*nrow(d)/k)]
  test_indices <- fold_indices[(floor((k-i+1)*nrow(d)/k)+1):nrow(d)]
  
  # Split data into training and test sets
  train_data <- d[train_indices, ]
  test_data <- d[test_indices, ]
  
  # Build the model on training data
  model <- lm(mpg ~ wt + hp, data = train_data)
  
  # Predict on test data
  predictions <- predict(model, newdata = test_data)
  
  # Calculate RMSE for this fold
  rmse <- sqrt(mean((predictions - test_data$mpg)^2))
  fold_rmse[i] <- rmse
}

# Calculate the mean of the per-fold RMSEs
cv_rmse <- mean(fold_rmse)

# Print the cross-validated RMSE
print(cv_rmse)
