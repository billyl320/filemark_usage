# Cross-validated error for mtcars
d <- mtcars

set.seed(1)
k <- 5
fold_size <- nrow(d) %/% k
folds <- rep(1:k, each = fold_size, length.out = nrow(d))

fold_rmse <- numeric(k)

for (i in 1:k) {
  test_indices <- which(folds == i)
  train_indices <- setdiff(1:nrow(d), test_indices)
  
  train_data <- d[train_indices, ]
  test_data <- d[test_indices, ]
  
  model <- lm(mpg ~ wt + hp, data = train_data)
  predictions <- predict(model, newdata = test_data)
  
  rmse <- sqrt(mean((test_data$mpg - predictions)^2))
  fold_rmse[i] <- rmse
}

cv_rmse <- mean(fold_rmse)

print(cv_rmse)
