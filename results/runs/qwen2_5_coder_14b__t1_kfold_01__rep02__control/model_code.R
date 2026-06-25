# Cross-validated error for mtcars
d <- mtcars

# Hand-code 5-fold CV (set.seed(1)) for lm(mpg ~ wt + hp)
set.seed(1)
n <- nrow(d)
k <- 5
fold_size <- ceiling(n / k)
fold_rmse <- numeric(k)

for (i in 1:k) {
  # Create training and test indices
  test_indices <- ((i - 1) * fold_size + 1):(min(i * fold_size, n))
  train_indices <- setdiff(1:n, test_indices)
  
  # Split the data into training and test sets
  train_data <- d[train_indices, ]
  test_data <- d[test_indices, ]
  
  # Fit the model on the training data
  model <- lm(mpg ~ wt + hp, data = train_data)
  
  # Predict on the test data
  predictions <- predict(model, newdata = test_data)
  
  # Calculate RMSE for this fold
  rmse <- sqrt(mean((predictions - test_data$mpg)^2))
  fold_rmse[i] <- rmse
}

# Store the mean of the per-fold RMSEs in 'cv_rmse'
cv_rmse <- mean(fold_rmse)

# Print the results
print(paste("Fold RMSEs:", paste(round(fold_rmse, 3), collapse = ", ")))
print(paste("CV RMSE:", round(cv_rmse, 3)))
