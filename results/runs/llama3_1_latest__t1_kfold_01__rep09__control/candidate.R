# Cross-validated error for mtcars
set.seed(1)
d <- mtcars
n <- nrow(d)
k <- 5
folds <- sample(seq_len(k), n, replace = TRUE)

fold_rmse <- numeric(k)
for (i in seq_len(k)) {
  train_idx <- d$folds != i
  test_idx <- d$folds == i
  model <- lm(mpg ~ wt + hp, data = d[train_idx, ])
  pred <- predict(model, newdata = d[test_idx, ])
  fold_rmse[i] <- sqrt(mean((d$mpg[test_idx] - pred)^2))
}

cv_rmse <- mean(fold_rmse)
print(paste("Cross-validated RMSE:", cv_rmse))
