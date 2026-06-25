# Cross-validated error for mtcars
d <- mtcars

# Set seed for reproducibility
set.seed(1)

# Number of folds
k <- 5

# Split data into k folds
fold_indices <- sample(1:k, nrow(d), replace = TRUE)
folds <- split(seq_len(nrow(d)), fold_indices)

# Initialize vector to store RMSEs for each fold
fold_rmse <- numeric(k)

# Perform 5-fold cross-validation
for (i in seq_along(folds)) {
  # Training data: all rows except those in the i-th fold
  train_data <- d[-folds[[i]], ]
  
  # Test data: rows in the i-th fold
  test_data <- d[folds[[i]], ]
  
  # Build model on training data
  model <- lm(mpg ~ wt + hp, data = train_data)
  
  # Predict on test data
  predictions <- predict(model, newdata = test_data)
  
  # Calculate RMSE for the fold
  rmse <- sqrt(mean((predictions - test_data$mpg)^2))
  
  # Store the RMSE for this fold
  fold_rmse[i] <- rmse
}

# Calculate the mean of the per-fold RMSEs
cv_rmse <- mean(fold_rmse)

# Print the cross-validated RMSE
print(cv_rmse)
