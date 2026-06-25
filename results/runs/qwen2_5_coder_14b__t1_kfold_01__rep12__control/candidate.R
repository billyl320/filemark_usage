# Cross-validated error for mtcars
d <- mtcars

# Hand-code 5-fold CV (set.seed(1)) for lm(mpg ~ wt + hp); store the fold count in 'k'.
set.seed(1)
n <- nrow(d)
k <- 5
fold_size <- ceiling(n / k)
folds <- rep(1:k, each = fold_size, length.out = n)

# Store the 5 per-fold RMSEs in a numeric vector 'fold_rmse'.
fold_rmse <- numeric(k)

for (i in 1:k) {
  train_indices <- which(folds != i)
  test_indices <- which(folds == i)
  
  train_data <- d[train_indices, ]
  test_data <- d[test_indices, ]
  
  model <- lm(mpg ~ wt + hp, data = train_data)
  predictions <- predict(model, newdata = test_data)
  
  rmse <- sqrt(mean((test_data$mpg - predictions)^2))
  fold_rmse[i] <- rmse
}

# Store the mean of the per-fold RMSEs in 'cv_rmse'.
cv_rmse <- mean(fold_rmse)

# Output the results
print(cv_rmse)
