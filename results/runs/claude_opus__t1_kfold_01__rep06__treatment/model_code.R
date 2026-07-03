# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

# Number of folds
k <- 5

# Assign observations to folds reproducibly
set.seed(1)
n <- nrow(d)
folds <- sample(rep(seq_len(k), length.out = n))

# Per-fold test RMSEs
fold_rmse <- numeric(k)

for (i in seq_len(k)) {
  test_idx  <- which(folds == i)
  train_idx <- which(folds != i)

  train_data <- d[train_idx, ]
  test_data  <- d[test_idx, ]

  fit <- lm(mpg ~ wt + hp, data = train_data)
  preds <- predict(fit, newdata = test_data)

  fold_rmse[i] <- sqrt(mean((test_data$mpg - preds)^2))
}

# Overall cross-validated RMSE (mean of per-fold RMSEs)
cv_rmse <- mean(fold_rmse)

print(fold_rmse)
print(cv_rmse)
