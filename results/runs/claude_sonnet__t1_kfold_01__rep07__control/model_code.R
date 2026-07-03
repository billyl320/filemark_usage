# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

k <- 5
set.seed(1)

n <- nrow(d)
folds <- sample(rep(1:k, length.out = n))

fold_rmse <- numeric(k)

for (i in 1:k) {
  test_idx <- which(folds == i)
  train_idx <- which(folds != i)

  fit <- lm(mpg ~ wt + hp, data = d[train_idx, , drop = FALSE])
  pred <- predict(fit, newdata = d[test_idx, , drop = FALSE])
  actual <- d[test_idx, "mpg"]

  fold_rmse[i] <- sqrt(mean((actual - pred)^2))
}

cv_rmse <- mean(fold_rmse)

print(fold_rmse)
print(cv_rmse)
