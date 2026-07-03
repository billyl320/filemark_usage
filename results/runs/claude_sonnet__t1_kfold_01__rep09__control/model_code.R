# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

set.seed(1)

k <- 5
n <- nrow(d)
folds <- sample(rep(1:k, length.out = n))

fold_rmse <- numeric(k)

for (i in 1:k) {
  test_idx <- which(folds == i)
  train_idx <- which(folds != i)

  train_data <- d[train_idx, ]
  test_data <- d[test_idx, ]

  model <- lm(mpg ~ wt + hp, data = train_data)
  preds <- predict(model, newdata = test_data)
  actual <- test_data$mpg

  fold_rmse[i] <- sqrt(mean((actual - preds)^2))
}

cv_rmse <- mean(fold_rmse)

print(fold_rmse)
print(cv_rmse)
