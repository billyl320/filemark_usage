# Cross-validated error for mtcars
d <- mtcars

# Set seed for reproducibility
set.seed(1)

# Define the number of folds
k <- 5

# Calculate the fold size
fold_size <- nrow(d) %/% k

# Initialize a vector to store RMSEs for each fold
fold_rmse <- numeric(k)

# Perform 5-fold cross-validation
for (i in 1:k) {
  # Create training and test indices
  test_indices <- ((i - 1) * fold_size + 1):(i * fold_size)
  if (i == k) {
    test_indices <- c(test_indices, (k - 1) * fold_size + 1:nrow(d))
  }
  train_indices <- setdiff(1:nrow(d), test_indices)
  
  # Split the data into training and test sets
  d_train <- d[train_indices, ]
  d_test <- d[test_indices, ]
  
  # Build the model on the training set
  model <- lm(mpg ~ wt + hp, data = d_train)
  
  # Predict on the test set
  predictions <- predict(model, newdata = d_test)
  
  # Calculate RMSE for this fold
  rmse <- sqrt(mean((d_test$mpg - predictions)^2))
  fold_rmse[i] <- rmse
}

# Calculate the mean of the per-fold RMSEs
cv_rmse <- mean(fold_rmse)

# Print the cross-validated RMSE
print(cv_rmse)
