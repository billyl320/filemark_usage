d <- mtcars
set.seed(1)

k = 5 # number of folds
fold_rmse = rep(NA, k)
cv_rmse = NA

# split data into training and test sets for each fold
for (i in 1:k) {
  train_idx = sample(nrow(d), nrow(d)/k * i)
  test_idx = setdiff(1:nrow(d), train_idx)
  
  # fit model to training data
  model <- lm(mpg ~ wt + hp, data=d[train_idx,])
  
  # predict on test data
  predictions <- predict(model, newdata=d[test_idx,])
  
  # calculate RMSE for this fold
  fold_rmse[i] <- sqrt(mean((d$mpg[test_idx] - predictions)^2))
}

# store overall cross-validated RMSE
cv_rmse <- mean(fold_rmse)
