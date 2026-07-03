# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

set.seed(1)

# number of folds
k <- 5

n <- nrow(d)

# randomly assign each observation to one of k folds
fold_id <- sample(rep(seq_len(k), length.out = n))

# store per-fold RMSEs
fold_rmse <- numeric(k)

for (i in seq_len(k)) {
  test_idx  <- which(fold_id == i)
  train_set <- d[-test_idx, , drop = FALSE]
  test_set  <- d[test_idx, , drop = FALSE]

  fit  <- lm(mpg ~ wt + hp, data = train_set)
  pred <- predict(fit, newdata = test_set)

  resid <- test_set$mpg - pred
  fold_rmse[i] <- sqrt(mean(resid^2))
}

# mean of the per-fold RMSEs
cv_rmse <- mean(fold_rmse)

print(fold_rmse)
print(cv_rmse)
