# Cross-validated error for mtcars
d <- mtcars
set.seed(1)

# 5-fold CV
k <- 5
folds <- sample(rep(1:k, length = nrow(d)), replace = TRUE)
fold_rmse <- numeric(k)

for (i in 1:k) {
  # create a subset of the data for training and testing
  train_idx <- d$folds != i
  test_idx <- d$folds == i
  
  # fit model on training data
  model <- lm(mpg ~ wt + hp, data = d[train_idx,])
  
  # predict on test data
  predictions <- predict(model, newdata = d[test_idx,])
  
  # calculate RMSE for this fold
  fold_rmse[i] <- sqrt(mean((d$mpg[test_idx] - predictions)^2))
}

# overall cross-validated RMSE (mean of per-fold RMSEs)
cv_rmse <- mean(fold_rmse)

print(paste("Cross-validated RMSE: ", cv_rmse))
