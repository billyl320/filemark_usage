# Cross-validated error for mtcars
d <- mtcars

# Implement 5-fold cross-validation by hand (base R only) for lm(mpg ~ wt + hp)
set.seed(1)
k <- 5
n <- nrow(d)

# Randomly assign each observation to one of k folds
folds <- sample(rep(1:k, length.out = n))

# Store the per-fold test RMSEs
fold_rmse <- numeric(k)

for (i in 1:k) {
  test_idx <- which(folds == i)
  train_idx <- which(folds != i)

  train_data <- d[train_idx, ]
  test_data <- d[test_idx, ]

  fit <- lm(mpg ~ wt + hp, data = train_data)
  preds <- predict(fit, newdata = test_data)

  actual <- test_data$mpg
  fold_rmse[i] <- sqrt(mean((actual - preds)^2))
}

# Overall cross-validated RMSE (mean of per-fold RMSEs)
cv_rmse <- mean(fold_rmse)

print(fold_rmse)
print(cv_rmse)
