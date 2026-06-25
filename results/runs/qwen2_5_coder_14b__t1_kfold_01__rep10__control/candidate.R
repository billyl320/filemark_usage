# Cross-validated error for mtcars
d <- mtcars

# Set seed for reproducibility
set.seed(1)

# Number of folds
k <- 5

# Create a vector to store the indices for each fold
fold_indices <- sample(rep(1:k, length.out = nrow(d)))

# Initialize a numeric vector to store RMSEs for each fold
fold_rmse <- numeric(k)

# Perform 5-fold cross-validation
for (i in 1:k) {
  # Split data into training and testing sets
  train_data <- d[fold_indices != i, ]
  test_data <- d[fold_indices == i, ]
  
  # Fit the model on the training data
  model <- lm(mpg ~ wt + hp, data = train_data)
  
  # Predict on the test data
  predictions <- predict(model, newdata = test_data)
  
  # Calculate RMSE for this fold
  rmse <- sqrt(mean((test_data$mpg - predictions)^2))
  fold_rmse[i] <- rmse
}

# Calculate the mean of the per-fold RMSEs
cv_rmse <- mean(fold_rmse)

# Print the cross-validated RMSE
print(cv_rmse)
