# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

# Implement 5-fold cross-validation by hand for lm(mpg ~ wt + hp).
k <- 5
set.seed(1)

# Randomly assign each observation to one of k folds.
n <- nrow(d)
fold_id <- sample(rep(1:k, length.out = n))

# Per-fold test RMSEs.
fold_rmse <- numeric(k)

for (i in 1:k) {
  test_idx <- which(fold_id == i)
  train <- d[-test_idx, ]
  test <- d[test_idx, ]

  fit <- lm(mpg ~ wt + hp, data = train)
  pred <- predict(fit, newdata = test)

  fold_rmse[i] <- sqrt(mean((test$mpg - pred)^2))
}

# Overall cross-validated RMSE (mean of per-fold RMSEs).
cv_rmse <- mean(fold_rmse)
