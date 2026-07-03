# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

# 1. Hand-code 5-fold CV for lm(mpg ~ wt + hp)
set.seed(1)
k <- 5

n <- nrow(d)
# assign each observation to one of k folds at random
fold_id <- sample(rep(1:k, length.out = n))

# 2. Per-fold RMSEs
fold_rmse <- numeric(k)
for (i in 1:k) {
  test_idx <- which(fold_id == i)
  train <- d[-test_idx, , drop = FALSE]
  test  <- d[test_idx, , drop = FALSE]

  fit  <- lm(mpg ~ wt + hp, data = train)
  pred <- predict(fit, newdata = test)

  fold_rmse[i] <- sqrt(mean((test$mpg - pred)^2))
}

# 3. Mean of the per-fold RMSEs
cv_rmse <- mean(fold_rmse)

print(fold_rmse)
print(cv_rmse)
