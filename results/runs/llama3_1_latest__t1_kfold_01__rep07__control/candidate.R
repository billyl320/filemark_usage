# Cross-validated error for mtcars
set.seed(1)
d <- mtcars
n <- nrow(d)
k <- 5
folds <- split(seq_len(n), rep(1:k, each = floor(n/k) + (n %% k > 0)))
fold_rmse <- numeric(k)

for (i in seq_len(k)) {
  train_idx <- setdiff(folds[[i]], d$mpg)
  test_idx <- folds[[i]]
  model <- lm(mpg ~ wt + hp, data = d[train_idx, ])
  fit <- predict(model, newdata = d[test_idx, ])
  rmse <- sqrt(mean((d$mpg[test_idx] - fit)^2))
  fold_rmse[i] <- rmse
}

cv_rmse <- mean(fold_rmse)
