# Cross-validated error for mtcars
d <- mtcars

# Set seed for reproducibility
set.seed(1)

# Define the number of folds
k <- 5

# Calculate fold sizes
fold_size <- nrow(d) %/% k
remainder <- nrow(d) %% k

# Create a vector to store RMSEs for each fold
fold_rmse <- numeric(k)

# Perform 5-fold cross-validation
for (i in 1:k) {
  # Determine the start and end indices for the current fold
  start_index <- ((i - 1) * fold_size + 1) + ifelse(i > remainder, remainder, 0)
  end_index <- start_index + fold_size - 1
  
  # Split the data into training and validation sets
  train_indices <- c(1:nrow(d))[-c(start_index:end_index)]
  test_indices <- c(start_index:end_index)
  
  # Fit the model on the training set
  model <- lm(mpg ~ wt + hp, data = d[train_indices, ])
  
  # Predict on the validation set
  predictions <- predict(model, newdata = d[test_indices, ])
  
  # Calculate RMSE for the current fold
  rmse <- sqrt(mean((d$mpg[test_indices] - predictions)^2))
  fold_rmse[i] <- rmse
}

# Calculate the mean of the per-fold RMSEs
cv_rmse <- mean(fold_rmse)

# Print the cross-validated RMSE
print(cv_rmse)
