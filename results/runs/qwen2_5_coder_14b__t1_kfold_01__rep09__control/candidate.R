# Cross-validated error for mtcars
d <- mtcars

# Set seed for reproducibility
set.seed(1)

# Number of folds
k <- 5

# Calculate fold size
fold_size <- nrow(d) %/% k

# Initialize vector to store RMSEs for each fold
fold_rmse <- numeric(k)

# Perform 5-fold cross-validation
for (i in 1:k) {
  # Determine the range of rows for the current fold
  start_row <- ((i - 1) * fold_size) + 1
  end_row <- ifelse(i == k, nrow(d), i * fold_size)
  
  # Create training and testing sets
  test_indices <- start_row:end_row
  train_indices <- setdiff(1:nrow(d), test_indices)
  
  d_train <- d[train_indices, ]
  d_test <- d[test_indices, ]
  
  # Build the model on the training data
  model <- lm(mpg ~ wt + hp, data = d_train)
  
  # Predict on the testing data
  predictions <- predict(model, newdata = d_test)
  
  # Calculate RMSE for the current fold
  rmse <- sqrt(mean((predictions - d_test$mpg)^2))
  fold_rmse[i] <- rmse
}

# Calculate the mean of the per-fold RMSEs
cv_rmse <- mean(fold_rmse)

# Print the cross-validated RMSE
print(cv_rmse)
