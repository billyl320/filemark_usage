# Cross-validated error for mtcars
d <- mtcars
set.seed(1)
k <- 5
fold_rmse <- numeric(k)

# Hand-coded 5-fold CV
idx <- sample(1:nrow(d), nrow(d))
folds <- split(idx, ceiling(seq_along(idx) / k))

for (i in 1:k) {
  test_idx <- folds[[i]]
  train_idx <- setdiff(1:nrow(d), test_idx)
  d_train <- d[train_idx, ]
  d_test <- d[test_idx, ]
  
  # fit model on training data
  model <- lm(mpg ~ wt + hp, data = d_train)
  
  # predict and calculate RMSE for this fold
  pred <- predict(model, newdata = d_test)
  rmse <- sqrt(mean((d_test$mpg - pred)^2))
  fold_rmse[i] <- rmse
}

# store mean of per-fold RMSEs in 'cv_rmse'
cv_rmse <- mean(fold_rmse)
