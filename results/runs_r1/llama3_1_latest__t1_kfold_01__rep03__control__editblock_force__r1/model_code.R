# Cross-validated error for mtcars
d <- mtcars
set.seed(1)
k <- 5
fold_rmse <- numeric(k)

for (i in 1:k) {
  idx <- sample(1:nrow(d), nrow(d)/k, replace = FALSE)
  train_idx <- setdiff(1:nrow(d), idx)
  test_idx <- idx
  
  # build a model of mpg ~ wt + hp and evaluate it by CV
  mod <- lm(mpg ~ wt + hp, data = d[train_idx, ])
  pred <- predict(mod, newdata = d[test_idx, ])
  rmse <- sqrt(mean((d$mpg[test_idx] - pred)^2))
  
  fold_rmse[i] <- rmse
}

cv_rmse <- mean(fold_rmse)
