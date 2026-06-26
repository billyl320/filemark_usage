# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

# Set seed for reproducibility
set.seed(1)

# Number of folds
k <- 5

# Create fold indices
n <- nrow(d)
fold_indices <- rep(1:k, length.out = n)

# Shuffle the fold indices
fold_indices <- sample(fold_indices, n)

# Initialize vector to store RMSEs
fold_rmse <- numeric(k)

# Perform cross-validation
for(i in 1:k) {
  # Create train and test sets
  test_indices <- which(fold_indices == i)
  train_data <- d[-test_indices, ]
  test_data <- d[test_indices, ]
  
  # Fit model on training data
  model <- lm(mpg ~ wt + hp, data = train_data)
  
  # Make predictions on test data
  predictions <- predict(model, newdata = test_data)
  
  # Calculate RMSE for this fold
  rmse <- sqrt(mean((test_data$mpg - predictions)^2))
  
  # Store RMSE
  fold_rmse[i] <- rmse
}

# Calculate mean CV RMSE
cv_rmse <- mean(fold_rmse)
