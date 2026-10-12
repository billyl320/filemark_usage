# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

k <- 5
set.seed(1)
n <- nrow(d)
indices <- sample(1:n)
folds <- rep(1:k, length.out = n)
fold_rmse <- numeric(k)

for (i in 1:k) {
  train_idx <- indices[folds != i]
  test_idx <- indices[folds == i]
  
  model <- lm(mpg ~ wt + hp, data = d[train_idx, ])
  preds <- predict(model, newdata = d[test_idx, ])
  actuals <- d$mpg[test_idx]
  
  fold_rmse[i] <- sqrt(mean((actuals - preds)^2))
}

cv_rmse <- mean(fold_rmse)
