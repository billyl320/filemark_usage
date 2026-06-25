# Cross-validated error for mtcars
d <- mtcars

# Set seed for reproducibility
set.seed(1)

# Number of folds
k <- 5

# Calculate fold sizes
n <- nrow(d)
fold_size <- ceiling(n / k)

# Initialize vector to store RMSEs for each fold
fold_rmse <- numeric(k)

# Perform 5-fold cross-validation
for (i in 1:k) {
  # Determine the indices for the current fold
  start_idx <- (i - 1) * fold_size + 1
  end_idx <- min(i * fold_size, n)
  fold_indices <- start_idx:end_idx
  
  # Split data into training and validation sets
  train_data <- d[-fold_indices, ]
  val_data <- d[fold_indices, ]
  
  # Build the model on the training set
  model <- lm(mpg ~ wt + hp, data = train_data)
  
  # Predict on the validation set
  predictions <- predict(model, newdata = val_data)
  
  # Calculate RMSE for the current fold
  rmse <- sqrt(mean((predictions - val_data$mpg)^2))
  fold_rmse[i] <- rmse
}

# Calculate the mean of the per-fold RMSEs
cv_rmse <- mean(fold_rmse)

# Print the results
print(cv_rmse)
