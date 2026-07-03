# Cross-validated error for mtcars
d <- mtcars

k <- 5
set.seed(1)
folds <- sample(rep(1:k, length.out = nrow(d)))

fold_rmse <- numeric(k)

for (i in 1:k) {
  test_idx <- which(folds == i)
  train_idx <- which(folds != i)

  train_data <- d[train_idx, ]
  test_data <- d[test_idx, ]

  model <- lm(mpg ~ wt + hp, data = train_data)
  preds <- predict(model, newdata = test_data)

  fold_rmse[i] <- sqrt(mean((test_data$mpg - preds)^2))
}

cv_rmse <- mean(fold_rmse)

print(fold_rmse)
print(cv_rmse)
