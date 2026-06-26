# Cross-validated error for mtcars
d <- mtcars
set.seed(1)

# Implement 5-fold cross-validation by hand (base R only)
k <- 5
fold_rmse <- numeric(k)
cv_rmse <- 0

for (i in 1:k) {
  # Split the data into training and test sets
  idx <- sample(nrow(d), nrow(d))
  train_idx <- idx[-(i * nrow(d)/k):((i + 1) * nrow(d)/k - 1)]
  test_idx <- (i * nrow(d)/k):((i + 1) * nrow(d)/k - 1)
  
  # Fit the model to the training data
  fit <- lm(mpg ~ wt + hp, data = d[idx[train_idx], ])
  
  # Predict on the test set
  predictions <- predict(fit, newdata = d[idx[test_idx], ])
  
  # Calculate RMSE for this fold
  fold_rmse[i] <- sqrt(mean((d$mpg[idx[test_idx]] - predictions)^2))
}

# Store the overall cross-validated RMSE (the mean of the per-fold RMSEs)
cv_rmse <- mean(fold_rmse)

print(paste("Cross-validated RMSE: ", cv_rmse))
