# Cross-validated error for mtcars
d <- mtcars
set.seed(1)

# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
k <- 5 # number of folds
fold_rmse <- numeric(k) # per-fold test RMSEs

for (i in 1:k) {
  idx <- sample(nrow(d), nrow(d)/k)
  train_idx <- idx[-i]
  test_idx <- idx[i]
  d_train <- d[train_idx, ]
  d_test <- d[test_idx, ]
  model <- lm(mpg ~ wt + hp, data = d_train)
  pred <- predict(model, newdata = d_test)
  fold_rmse[i] <- sqrt(mean((d_test$mpg - pred)^2))
}

cv_rmse <- mean(fold_rmse)

# output
cat("Cross-validated RMSE:", cv_rmse, "\n")
