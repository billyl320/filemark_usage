# Set seed for reproducibility
set.seed(1)

# Load built-in dataset mtcars
data(mtcars)
d <- mtcars

# Define number of folds (k) and initialize vector to store per-fold RMSEs
k <- 5
fold_rmse <- numeric(k)

# Perform k-fold CV
for (i in 1:k) {
  # Split data into training and test sets for current fold
  idx <- sample(1:nrow(d), nrow(d))
  train_idx <- idx[-(i * nrow(d)/k):((i + 1) * nrow(d)/k)]
  test_idx <- (i * nrow(d)/k):((i + 1) * nrow(d)/k)
  
  # Fit model to training data
  fit <- lm(mpg ~ wt + hp, data = d[train_idx, ])
  
  # Make predictions on test set and compute RMSE for current fold
  pred <- predict(fit, newdata = d[test_idx, ])
  rmse <- sqrt(mean((d$mpg[test_idx] - pred)^2))
  fold_rmse[i] <- rmse
}

# Compute mean of per-fold RMSEs (CV error)
cv_rmse <- mean(fold_rmse)

print(paste("Cross-validated error for model mpg ~ wt + hp: ", cv_rmse))
