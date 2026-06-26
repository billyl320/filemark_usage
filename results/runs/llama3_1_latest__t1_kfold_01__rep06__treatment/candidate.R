# Cross-validated error for mtcars
d <- mtcars
set.seed(1)

# Implement 5-fold cross-validation by hand
k <- 5
folds <- sample(rep(1:k, length.out = nrow(d)), replace = TRUE)
fold_rmse <- numeric(k)

for (i in 1:k) {
  # Create a training set and a test set
  train_idx <- folds != i
  test_idx <- folds == i
  
  # Fit the model on the training data
  fit <- lm(mpg ~ wt + hp, data = d[train_idx, ])
  
  # Make predictions for the test data
  pred <- predict(fit, newdata = d[test_idx, ])
  
  # Calculate RMSE for this fold
  fold_rmse[i] <- sqrt(mean((d$mpg[test_idx] - pred)^2))
}

# Store the overall cross-validated RMSE (the mean of the per-fold RMSEs)
cv_rmse <- mean(fold_rmse)

print(paste("Cross-validated RMSE: ", cv_rmse))
