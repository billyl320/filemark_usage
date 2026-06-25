# Cross-validated error for mtcars
d <- mtcars

# Set seed for reproducibility
set.seed(1)

# Hand-code 5-fold CV for lm(mpg ~ wt + hp)
k <- 5
n <- nrow(d)
fold_size <- ceiling(n / k)
fold_rmse <- numeric(k)

for (i in 1:k) {
  # Create training and test indices
  test_indices <- ((i - 1) * fold_size + 1):(min(i * fold_size, n))
  train_indices <- setdiff(1:n, test_indices)
  
  # Split the data into training and test sets
  d_train <- d[train_indices, ]
  d_test <- d[test_indices, ]
  
  # Fit the model on the training data
  model <- lm(mpg ~ wt + hp, data = d_train)
  
  # Predict on the test data
  predictions <- predict(model, newdata = d_test)
  
  # Calculate RMSE for this fold
  rmse <- sqrt(mean((d_test$mpg - predictions)^2))
  fold_rmse[i] <- rmse
}

# Store the mean of the per-fold RMSEs in 'cv_rmse'
cv_rmse <- mean(fold_rmse)

# Print the results
print(fold_rmse)
print(cv_rmse)
