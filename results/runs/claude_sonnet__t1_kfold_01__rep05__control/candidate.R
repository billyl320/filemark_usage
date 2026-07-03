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

  train_d <- d[train_idx, ]
  test_d <- d[test_idx, ]

  fit <- lm(mpg ~ wt + hp, data = train_d)
  preds <- predict(fit, newdata = test_d)

  fold_rmse[i] <- sqrt(mean((test_d$mpg - preds)^2))
}

cv_rmse <- mean(fold_rmse)

print(fold_rmse)
print(cv_rmse)
