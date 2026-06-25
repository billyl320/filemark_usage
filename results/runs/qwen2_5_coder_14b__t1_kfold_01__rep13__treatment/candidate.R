# Cross-validated error for mtcars
d <- mtcars

# Set seed for reproducibility
set.seed(1)

# Build a model of mpg ~ wt + hp and evaluate it by 5-fold CV (base R only; do not use any CV package)
k <- 5
n <- nrow(d)
fold_size <- ceiling(n / k)
folds <- sample(rep(1:k, length.out = n))

fold_rmse <- numeric(k)

for (i in 1:k) {
  # Training data: all rows except those in the i-th fold
  train_data <- d[folds != i, ]
  
  # Test data: only those in the i-th fold
  test_data <- d[folds == i, ]
  
  # Fit linear model on training data
  model <- lm(mpg ~ wt + hp, data = train_data)
  
  # Predict on test data
  predictions <- predict(model, newdata = test_data)
  
  # Calculate RMSE for the fold
  rmse <- sqrt(mean((predictions - test_data$mpg)^2))
  fold_rmse[i] <- rmse
}

# Store the overall cross-validated RMSE (the mean of the per-fold RMSEs) in 'cv_rmse'
cv_rmse <- mean(fold_rmse)

# Output the results
cat("Per-fold RMSEs:", paste(round(fold_rmse, 2), collapse = ", "), "\n")
cat("Overall CV RMSE:", round(cv_rmse, 2), "\n")
