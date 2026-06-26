# Cross-validated error for mtcars
set.seed(1)
d <- mtcars
k <- 5 # number of folds
fold_rmse <- numeric(k) # per-fold test RMSEs
cv_rmse <- 0 # overall cross-validated RMSE (mean of the per-fold RMSEs)

# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
for(i in 1:k){
  idx <- sample(1:nrow(d), nrow(d)/k, replace = FALSE)
  test_idx <- idx[i]
  train_idx <- setdiff(1:nrow(d), test_idx)
  
  # fit model to training data
  fit <- lm(mpg ~ wt + hp, data = d[train_idx,])
  
  # predict on test data
  pred <- predict(fit, newdata = d[test_idx,])
  
  # calculate RMSE for this fold
  fold_rmse[i] <- sqrt(mean((d$mpg[test_idx] - pred)^2))
}

# overall cross-validated RMSE (mean of the per-fold RMSEs)
cv_rmse <- mean(fold_rmse)

print(cv_rmse) # print the overall CV RMSE
