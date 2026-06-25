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
  # Determine the indices for the current fold and the training set
  fold_indices <- ((i - 1) * fold_size + 1):(min(i * fold_size, n))
  train_indices <- setdiff(1:n, fold_indices)
  
  # Split the data into training and test sets
  d_train <- d[train_indices, ]
  d_test <- d[fold_indices, ]
  
  # Fit the linear model on the training set
  model <- lm(mpg ~ wt + hp, data = d_train)
  
  # Predict on the test set
  predictions <- predict(model, newdata = d_test)
  
  # Calculate RMSE for the current fold
  rmse <- sqrt(mean((predictions - d_test$mpg)^2))
  fold_rmse[i] <- rmse
}

# Calculate the mean of the per-fold RMSEs
cv_rmse <- mean(fold_rmse)

# Print the cross-validated RMSE
print(cv_rmse)
