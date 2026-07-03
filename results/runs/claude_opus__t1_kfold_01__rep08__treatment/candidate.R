# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

# Number of folds
k <- 5

# Assign observations to folds (use set.seed(1) before assigning folds)
set.seed(1)
n <- nrow(d)
fold_id <- sample(rep(1:k, length.out = n))

# Per-fold test RMSEs
fold_rmse <- numeric(k)

for (i in 1:k) {
  test_idx <- which(fold_id == i)
  train <- d[-test_idx, ]
  test <- d[test_idx, ]

  fit <- lm(mpg ~ wt + hp, data = train)
  pred <- predict(fit, newdata = test)

  fold_rmse[i] <- sqrt(mean((test$mpg - pred)^2))
}

# Overall cross-validated RMSE (mean of per-fold RMSEs)
cv_rmse <- mean(fold_rmse)

print(fold_rmse)
print(cv_rmse)
