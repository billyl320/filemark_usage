# Cross-validated error for mtcars
d <- mtcars
set.seed(1)

# Implement 5-fold cross-validation by hand
k <- 5
folds <- split(seq_along(mtcars$mpg), cut(seq_along(mtcars$mpg), k, labels = FALSE))

fold_rmse <- numeric(k)
cv_rmse <- numeric(1)

for (i in seq_len(k)) {
  # Train model on all data except the i-th fold
  train_data <- mtcars[-folds[[i]], ]
  test_data <- mtcars[folds[[i]], ]
  
  # Fit the model to the training data
  fit <- lm(mpg ~ wt + hp, data = train_data)
  
  # Predict on the test data
  predictions <- predict(fit, newdata = test_data)
  
  # Calculate RMSE for this fold
  fold_rmse[i] <- sqrt(mean((test_data$mpg - predictions)^2))
}

# Store overall cross-validated RMSE (mean of per-fold RMSEs)
cv_rmse[1] <- mean(fold_rmse)

print(paste("Cross-validated RMSE: ", cv_rmse))
