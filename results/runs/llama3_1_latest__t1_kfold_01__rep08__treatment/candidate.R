# Cross-validated error for mtcars
d <- mtcars
set.seed(1)

# Split data into training and testing sets
k <- 5
folds <- split(seq_len(nrow(d)), sample(k, nrow(d), replace = TRUE))
fold_rmse <- numeric(k)
cv_rmse <- numeric()

for (i in seq_len(k)) {
  # Get the indices of the current fold
  idx <- which(folds[[i]] == folds[[i]])
  
  # Train model on remaining data and predict test set
  train_data <- d[-idx, ]
  test_data <- d[idx, ]
  model <- lm(mpg ~ wt + hp, data = train_data)
  predictions <- predict(model, newdata = test_data)
  
  # Calculate RMSE for current fold
  fold_rmse[i] <- sqrt(mean((predictions - test_data$mpg)^2))
}

# Store overall cross-validated RMSE (mean of per-fold RMSEs)
cv_rmse <- mean(fold_rmse)

print(cv_rmse)
