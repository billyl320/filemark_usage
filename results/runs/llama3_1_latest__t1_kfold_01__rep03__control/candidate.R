# Cross-validated error for mtcars
d <- mtcars
set.seed(1)
k <- 5
fold_rmse <- numeric(k)

for (i in 1:k) {
  # Split the data into training and test sets
  idx <- sample(nrow(d), nrow(d)/k)
  train_idx <- idx[-i]
  test_idx <- idx[i]
  
  # Build a model of mpg ~ wt + hp using the training set
  model <- lm(mpg ~ wt + hp, data = d[train_idx, ])
  
  # Make predictions on the test set and compute RMSE
  pred <- predict(model, newdata = d[test_idx, ])
  fold_rmse[i] <- sqrt(mean((d$mpg[test_idx] - pred)^2))
}

# Compute mean of per-fold RMSEs
cv_rmse <- mean(fold_rmse)
