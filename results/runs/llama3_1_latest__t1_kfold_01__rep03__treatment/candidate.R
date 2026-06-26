# Cross-validated error for mtcars
set.seed(1)
d <- mtcars
k <- 5 # number of folds
fold_rmse <- numeric(k)

# split data into training and testing sets (hand-implemented k-fold CV)
folds <- sample(seq_len(nrow(d)), size = nrow(d), replace = FALSE)
for (i in seq_len(k)) {
  test_idx <- which(folds == i)
  train_idx <- setdiff(seq_len(nrow(d)), test_idx)
  d_train <- d[train_idx, ]
  d_test <- d[test_idx, ]
  
  # fit model to training data
  m <- lm(mpg ~ wt + hp, data = d_train)
  
  # predict on testing data and compute RMSE
  y_pred <- predict(m, newdata = d_test)
  fold_rmse[i] <- sqrt(mean((d_test$mpg - y_pred)^2))
}

# overall cross-validated RMSE (mean of per-fold RMSEs)
cv_rmse <- mean(fold_rmse)

print(paste("Cross-validated RMSE:", cv_rmse))
