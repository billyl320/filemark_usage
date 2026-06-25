# Cross-validated error for mtcars
d <- mtcars

# Set seed for reproducibility
set.seed(1)

# Define the number of folds
k <- 5

# Calculate the fold sizes
n <- nrow(d)
fold_sizes <- rep_len(c(n %/% k, n %% k), k)

# Create fold indices
folds <- split(sample(1:n), rep(1:k, fold_sizes))

# Initialize a vector to store per-fold RMSEs
fold_rmse <- numeric(k)

# Perform 5-fold cross-validation
for (i in 1:k) {
  # Split the data into training and test sets
  test_indices <- folds[[i]]
  train_indices <- setdiff(1:n, test_indices)
  
  train_data <- d[train_indices, ]
  test_data <- d[test_indices, ]
  
  # Fit the model on the training data
  model <- lm(mpg ~ wt + hp, data = train_data)
  
  # Predict on the test data
  predictions <- predict(model, newdata = test_data)
  
  # Calculate RMSE for the current fold
  rmse <- sqrt(mean((test_data$mpg - predictions)^2))
  fold_rmse[i] <- rmse
}

# Calculate the overall cross-validated RMSE
cv_rmse <- mean(fold_rmse)

# Print the results
print(paste("Per-fold RMSEs:", paste(round(fold_rmse, 3), collapse = ", ")))
print(paste("Overall CV RMSE:", round(cv_rmse, 3)))
