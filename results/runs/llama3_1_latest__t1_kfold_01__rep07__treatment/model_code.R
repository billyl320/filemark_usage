# Cross-validated error for mtcars
d <- mtcars

# Set seed for reproducibility
set.seed(1)

# Define number of folds
k <- 5

# Initialize vector to store per-fold test RMSEs
fold_rmse <- numeric(k)

# Loop over each fold
for (i in 1:k) {
  # Create a subset of the data, excluding the current fold
  train_idx <- setdiff(1:nrow(d), sample(nrow(d), k))
  test_idx <- sample(nrow(d), 1)
  
  # Fit the model on the training data
  fit <- lm(mpg ~ wt + hp, data = d[train_idx, ])
  
  # Predict on the test data
  pred <- predict(fit, newdata = d[test_idx, ])
  
  # Calculate RMSE for this fold
  fold_rmse[i] <- sqrt(mean((d$mpg[test_idx] - pred)^2))
}

# Store overall cross-validated RMSE (mean of per-fold RMSEs)
cv_rmse <- mean(fold_rmse)

print(cv_rmse)  # Print the cross-validated RMSE
