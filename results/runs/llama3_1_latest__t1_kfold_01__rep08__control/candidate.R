# Cross-validated error for mtcars
set.seed(1)
d <- mtcars

# Define the number of folds (5) and initialize fold count variable
k <- 0

# Initialize vector to store per-fold RMSEs
fold_rmse <- numeric(5)

# Perform 5-fold CV
for (i in 1:5) {
  # Calculate training index for current fold
  train_idx <- which((d$wt + d$hp %% 10 != i))
  
  # Extract data for current fold
  test_data <- d[train_idx, ]
  train_data <- d[-train_idx, ]
  
  # Fit model on training data and predict on test data
  y_pred <- lm(mpg ~ wt + hp, data = train_data)$fitted.values
  
  # Calculate RMSE for current fold
  rmse <- sqrt(mean((y_pred - test_data$mpg)^2))
  
  # Store per-fold RMSE in vector
  fold_rmse[i] <- rmse
  
  # Increment fold count variable
  k <- i
}

# Calculate mean of per-fold RMSEs
cv_rmse <- mean(fold_rmse)
