# Cross-validated error for mtcars
d <- mtcars

set.seed(1)

# Number of folds
k <- 5

# Initialize vector to store RMSEs for each fold
fold_rmse <- numeric(k)

# Calculate the number of observations per fold
n <- nrow(d)
fold_size <- ceiling(n / k)

# Perform 5-fold cross-validation
for (i in 1:k) {
  # Determine the range of indices for the current fold
  start_idx <- (i - 1) * fold_size + 1
  end_idx <- min(i * fold_size, n)
  
  # Split data into training and validation sets
  train_indices <- c(1:(start_idx - 1), (end_idx + 1):n)
  test_indices <- start_idx:end_idx
  
  train_data <- d[train_indices, ]
  test_data <- d[test_indices, ]
  
  # Fit the model on the training data
  model <- lm(mpg ~ wt + hp, data = train_data)
  
  # Predict on the validation data
  predictions <- predict(model, newdata = test_data)
  
  # Calculate RMSE for the current fold
  rmse <- sqrt(mean((test_data$mpg - predictions)^2))
  fold_rmse[i] <- rmse
}

# Calculate the mean of the per-fold RMSEs
cv_rmse <- mean(fold_rmse)

# Print the results
print(cv_rmse)
