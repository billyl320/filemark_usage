set.seed(1)
k <- 0
fold_rmse <- numeric(5)

# split data into folds (5-fold CV)
folds <- cut(seq_along(d$mpg), breaks = 5, labels = FALSE, ordered_result = TRUE)
for (i in unique(folds)) {
  k <- k + 1
  train_idx <- which(folds != i)
  test_idx <- which(folds == i)
  d_train <- d[train_idx, ]
  d_test <- d[test_idx, ]
  
  # fit model on training data and predict on test data
  mod <- lm(mpg ~ wt + hp, data = d_train)
  pred <- predict(mod, newdata = d_test)
  
  # compute RMSE for this fold
  rmse <- sqrt(mean((pred - d_test$mpg)^2))
  fold_rmse[k] <- rmse
}

# compute mean of per-fold RMSEs
cv_rmse <- mean(fold_rmse)

# print results
print(paste("Cross-validated RMSE: ", cv_rmse))
