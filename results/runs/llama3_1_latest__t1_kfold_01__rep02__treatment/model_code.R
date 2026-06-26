# Cross-validated error for mtcars
set.seed(1) # set seed before assigning folds
d <- mtcars
k <- 5 # number of folds

# split data into training and test sets using k-fold CV by hand
folds <- sample(rep(seq(k), length(d)/k))
fold_rmse <- numeric(k)

for (i in seq_along(folds)) {
  train_idx <- d$folds != i
  test_idx <- d$folds == i
  
  # fit model on training data and predict on test data
  mod <- lm(mpg ~ wt + hp, data = d[train_idx, ])
  pred <- predict(mod, newdata = d[test_idx, ])
  
  # calculate RMSE for this fold
  fold_rmse[i] <- sqrt(mean((d$mpg[test_idx] - pred)^2))
}

# overall cross-validated RMSE (mean of per-fold RMSEs)
cv_rmse <- mean(fold_rmse)

print(cv_rmse) # print the overall CV RMSE
