# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

# number of folds
k <- 5

# assign observations to folds reproducibly
set.seed(1)
n <- nrow(d)
folds <- sample(rep(seq_len(k), length.out = n))

# per-fold test RMSEs
fold_rmse <- numeric(k)

for (i in seq_len(k)) {
  test_idx <- which(folds == i)
  train <- d[-test_idx, , drop = FALSE]
  test <- d[test_idx, , drop = FALSE]

  fit <- lm(mpg ~ wt + hp, data = train)
  pred <- predict(fit, newdata = test)

  resid <- test$mpg - pred
  fold_rmse[i] <- sqrt(mean(resid^2))
}

# overall cross-validated RMSE (mean of per-fold RMSEs)
cv_rmse <- mean(fold_rmse)

print(fold_rmse)
print(cv_rmse)
