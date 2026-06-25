# Cross-validated error for mtcars
d <- mtcars

# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

set.seed(1)
k <- 5
n <- nrow(d)
fold_size <- floor(n / k)
folds <- rep(1:k, each = fold_size, length.out = n)

fold_rmse <- numeric(k)
for (i in 1:k) {
  test_indices <- which(folds == i)
  train_indices <- setdiff(1:n, test_indices)
  
  train_data <- d[train_indices, ]
  test_data <- d[test_indices, ]
  
  model <- lm(mpg ~ wt + hp, data = train_data)
  predictions <- predict(model, newdata = test_data)
  
  rmse <- sqrt(mean((predictions - test_data$mpg)^2))
  fold_rmse[i] <- rmse
}

cv_rmse <- mean(fold_rmse)

# Output the results
cat("Per-fold RMSEs:", fold_rmse, "\n")
cat("Overall CV RMSE:", cv_rmse, "\n")
