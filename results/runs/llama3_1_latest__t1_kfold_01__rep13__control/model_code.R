# Cross-validated error for mtcars
d <- mtcars

# Hand-code 5-fold CV (set.seed(1)) for lm(mpg ~ wt + hp); store the fold count in 'k'
set.seed(1)
n <- nrow(d)
fold_size <- floor(n / 5) + 1
k <- 0
fold_rmse <- numeric(5)

for (i in 1:5) {
  train_idx <- (i - 1) * fold_size + 1:i * fold_size
  test_idx <- setdiff(1:n, train_idx)
  d_train <- d[train_idx, ]
  d_test <- d[test_idx, ]
  
  # Fit model to training data and predict on test data
  fit <- lm(mpg ~ wt + hp, data = d_train)
  pred <- predict(fit, newdata = d_test)
  
  # Calculate RMSE for this fold
  rmse <- sqrt(mean((d_test$mpg - pred)^2))
  fold_rmse[i] <- rmse
  
  k <- i
}

# Store the mean of the per-fold RMSEs in 'cv_rmse'
cv_rmse <- mean(fold_rmse)
