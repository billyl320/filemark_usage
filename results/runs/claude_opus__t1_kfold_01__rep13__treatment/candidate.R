# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

# number of folds
k <- 5

# assign each observation to one of k folds (reproducibly)
set.seed(1)
n <- nrow(d)
fold_id <- sample(rep(seq_len(k), length.out = n))

# per-fold test RMSEs
fold_rmse <- numeric(k)

for (i in seq_len(k)) {
  test_idx  <- which(fold_id == i)
  train_idx <- which(fold_id != i)

  train_data <- d[train_idx, ]
  test_data  <- d[test_idx, ]

  fit <- lm(mpg ~ wt + hp, data = train_data)

  preds <- predict(fit, newdata = test_data)
  resid <- test_data$mpg - preds

  fold_rmse[i] <- sqrt(mean(resid^2))
}

# overall cross-validated RMSE (mean of per-fold RMSEs)
cv_rmse <- mean(fold_rmse)

print(fold_rmse)
print(cv_rmse)
