# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

set.seed(1)

# number of folds
k <- 5

# number of observations
n <- nrow(d)

# randomly assign each observation to one of k folds
fold_id <- sample(rep(1:k, length.out = n))

# storage for per-fold RMSEs
fold_rmse <- numeric(k)

# hand-coded k-fold cross-validation
for (i in 1:k) {
  test_idx  <- which(fold_id == i)
  train_idx <- which(fold_id != i)

  train_data <- d[train_idx, , drop = FALSE]
  test_data  <- d[test_idx, , drop = FALSE]

  fit <- lm(mpg ~ wt + hp, data = train_data)

  pred <- predict(fit, newdata = test_data)
  resid <- test_data$mpg - pred

  fold_rmse[i] <- sqrt(mean(resid^2))
}

# mean of the per-fold RMSEs
cv_rmse <- mean(fold_rmse)

print(fold_rmse)
print(cv_rmse)
