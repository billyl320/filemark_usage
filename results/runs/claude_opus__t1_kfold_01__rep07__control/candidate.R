# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

# Hand-coded 5-fold cross-validation for lm(mpg ~ wt + hp)
set.seed(1)

k <- 5

n <- nrow(d)

# Randomly assign each observation to one of k folds
fold_id <- sample(rep(seq_len(k), length.out = n))

# Store the per-fold RMSEs
fold_rmse <- numeric(k)

for (i in seq_len(k)) {
  test_idx <- which(fold_id == i)
  train <- d[-test_idx, , drop = FALSE]
  test <- d[test_idx, , drop = FALSE]

  fit <- lm(mpg ~ wt + hp, data = train)
  pred <- predict(fit, newdata = test)

  resid <- test$mpg - pred
  fold_rmse[i] <- sqrt(mean(resid^2))
}

# Mean of the per-fold RMSEs
cv_rmse <- mean(fold_rmse)

print(fold_rmse)
print(cv_rmse)
