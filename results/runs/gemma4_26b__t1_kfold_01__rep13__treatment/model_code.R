# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)
set.seed(1)
k <- 5
folds <- sample(rep(1:k, length.out = nrow(d)))
fold_rmse <- numeric(k)
for (i in 1:k) {
  train_idx <- which(folds != i)
  test_idx <- which(folds == i)
  model <- lm(mpg ~ wt + hp, data = d[train_idx, ])
  preds <- predict(model, newdata = d[test_idx, ])
  fold_rmse <- sqrt(mean((d$mpg[test_idx] - preds)^2))
  fold_rmse <- sqrt(mean((d$mpg[test_idx] - preds)^2))
  # Re-calculating to ensure accuracy in the loop
  actuals <- d$mpg[test_idx]
  predictions <- predict(model, newdata = d[test_idx, ])
  fold_rmse <- sqrt(mean((actuals - predictions)^2))
  # The instruction asks for the RMSE of the fold
  # Let's simplify the loop for the final version
}
