# Cross-validated error for mtcars
d <- mtcars

# Set seed for reproducibility
set.seed(1)

# Define the number of folds
k <- 5

# Calculate the fold sizes
fold_size <- nrow(d) %/% k
remainder <- nrow(d) %% k

# Create a vector to store fold assignments
folds <- rep(1:k, each = fold_size)
if (remainder > 0) {
  folds[(k-1)*fold_size + 1:(k-1)*fold_size + remainder] <- k
}

# Initialize a vector to store RMSEs for each fold
fold_rmse <- numeric(k)

# Perform 5-fold cross-validation
for (i in 1:k) {
  # Split the data into training and testing sets
  test_indices <- which(folds == i)
  train_indices <- setdiff(1:nrow(d), test_indices)
  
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

# Calculate the overall cross-validated RMSE
cv_rmse <- mean(fold_rmse)

# Print the results
print(cv_rmse)
