# Cross-validated error for mtcars
set.seed(1)
d <- mtcars
k <- 5 # number of folds

# split data into k groups
folds <- cut(seq_along(mtcars$mpg), breaks = k, labels = FALSE, ordered = TRUE)

# initialize vector to store per-fold test RMSEs
fold_rmse <- numeric(k)

# loop over each fold and compute the model's performance on the test set
for (i in 1:k) {
  # get indices of training data for current fold
  train_idx <- which(folds != i)
  
  # fit model to training data
  model <- lm(mpg ~ wt + hp, data = mtcars[train_idx,])
  
  # predict on test set
  predictions <- predict(model, newdata = mtcars[which(folds == i),])
  
  # compute RMSE for current fold
  rmse <- sqrt(mean((mtcars$mpg[which(folds == i)] - predictions)^2))
  
  # store the per-fold test RMSE in 'fold_rmse'
  fold_rmse[i] <- rmse
}

# compute overall cross-validated RMSE (mean of the per-fold RMSEs)
cv_rmse <- mean(fold_rmse)

print(paste("Cross-validated RMSE: ", cv_rmse))
