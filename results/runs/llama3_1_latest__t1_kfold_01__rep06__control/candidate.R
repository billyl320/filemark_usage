# Cross-validated error for mtcars
set.seed(1)
d <- mtcars
k <- 5 # number of folds
fold_rmse <- numeric(k) # vector to store per-fold RMSEs
cv_rmse <- 0 # initialize mean CV RMSE

# split data into k groups (folds)
groups <- cut(seq(nrow(d)), breaks = k, labels = FALSE, ordered = TRUE)

# loop through each fold and calculate the RMSE for that fold
for (i in 1:k) {
  test_idx <- which(groups == i)
  train_idx <- which(groups != i)
  d_test <- d[test_idx, ]
  d_train <- d[train_idx, ]
  
  # fit a model on the training data
  model <- lm(mpg ~ wt + hp, data = d_train)
  
  # predict on test set and calculate RMSE for this fold
  pred <- predict(model, newdata = d_test)
  rmse <- sqrt(mean((d_test$mpg - pred)^2))
  fold_rmse[i] <- rmse
  
  # update the mean CV RMSE (only after all folds have been processed)
  if (i == k) {
    cv_rmse <- mean(fold_rmse)
  }
}

# print results
print(paste("Cross-validated RMSE: ", round(cv_rmse, 2)))
