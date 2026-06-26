# Cross-validated error for mtcars
set.seed(1)
d <- mtcars

# Hand-code 5-fold CV
k <- 5
folds <- sample(rep(1:k, length = nrow(d) / k))
fold_rmse <- numeric(k)

for (i in unique(folds)) {
  train_idx <- d$folds != i
  test_idx <- d$folds == i
  
  # build a model of mpg ~ wt + hp and evaluate it by CV
  fit <- lm(mpg ~ wt + hp, data = d[train_idx, ])
  pred <- predict(fit, newdata = d[test_idx, ])
  rmse <- sqrt(mean((d$mpg[test_idx] - pred)^2))
  
  fold_rmse[i] <- rmse
}

# store the mean of the per-fold RMSEs in 'cv_rmse'
cv_rmse <- mean(fold_rmse)

print(paste("Cross-validated RMSE:", cv_rmse))
