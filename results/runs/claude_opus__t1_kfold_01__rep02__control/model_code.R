# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

# 1. Hand-code 5-fold CV (set.seed(1)) for lm(mpg ~ wt + hp)
set.seed(1)
k <- 5
n <- nrow(d)

# Randomly assign each observation to one of k folds
fold_id <- sample(rep(seq_len(k), length.out = n))

# 2. Store the 5 per-fold RMSEs in a numeric vector 'fold_rmse'
fold_rmse <- numeric(k)

for (i in seq_len(k)) {
  test_idx  <- which(fold_id == i)
  train_idx <- which(fold_id != i)

  train_data <- d[train_idx, ]
  test_data  <- d[test_idx, ]

  fit <- lm(mpg ~ wt + hp, data = train_data)
  pred <- predict(fit, newdata = test_data)

  resid <- test_data$mpg - pred
  fold_rmse[i] <- sqrt(mean(resid^2))
}

# 3. Store the mean of the per-fold RMSEs in 'cv_rmse'
cv_rmse <- mean(fold_rmse)

print(k)
print(fold_rmse)
print(cv_rmse)
