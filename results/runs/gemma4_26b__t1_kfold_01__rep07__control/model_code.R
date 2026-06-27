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
  train_idx <- which(folds != i)
  test_idx <- which(folds == i)
  
  model <- lm(mpg ~ wt + hp, data = d[train_idx, ])
  predictions <- predict(model, newdata = d[test_idx, ])
  
  rmse <- sqrt(mean((d$mpg[test_idx] - predictions)^2))
  fold_rmse[i] <- rmse
}

cv_rmse <- mean(fold_rmse)
