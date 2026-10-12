# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

set.seed(1)
k <- 5
n <- nrow(d)

# Create random indices and assign them to k folds
indices <- sample(1:n)
folds <- rep(1:k, length.out = n)

# Reorder data to align with the generated folds
d_cv <- d[indices, ]
folds_cv <- folds

fold_rmse <- numeric(k)

for (i in 1:k) {
  # Identify training and testing indices for the current fold
  train_idx <- folds_cv != i
  test_idx <- folds_cv == i
  
  # Fit the model on the training set
  model <- lm(mpg ~ wt + hp, data = d_cv[train_idx, ])
  
  # Predict on the test set
  predictions <- predict(model, newdata = d_cv[test_idx, ])
  actuals <- d_cv$mpg[test_idx]
  
  # Calculate RMSE for the current fold
  fold_rmse[i] <- sqrt(mean((actuals - predictions)^2))
}

# Calculate the mean of the per-fold RMSEs
cv_rmse <- mean(fold_rmse)
