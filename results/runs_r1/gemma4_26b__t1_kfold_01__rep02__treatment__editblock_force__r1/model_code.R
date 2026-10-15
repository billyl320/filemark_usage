<<<<<<< SEARCH
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)
=======
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
k <- 5
set.seed(1)
folds <- sample(rep(1:k, length.out = nrow(d)))
fold_rmse <- numeric(k)
for (i in 1:k) {
  train_idx <- which(folds != i)
  test_idx <- which(folds == i)
  fit <- lm(mpg ~ wt + hp, data = d[train_idx, ])
  preds <- predict(fit, newdata = d[test_idx, ])
  fold_rmse[i] <- sqrt(mean((d$mpg[test_idx] - preds)^2))
}
cv_rmse <- mean(fold_rmse)
>>>>>>> REPLACE
