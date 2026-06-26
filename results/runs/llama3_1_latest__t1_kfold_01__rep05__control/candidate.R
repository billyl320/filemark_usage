# Cross-validated error for mtcars
d <- mtcars
set.seed(1)
k <- 5
fold_rmse <- rep(NA, k)

for (i in 1:k) {
  # split data into training and test sets
  idx <- sample(nrow(d), nrow(d)/k)
  test_idx <- which(!idx == i)
  train_idx <- which(idx == i)
  
  # fit model to training set
  model <- lm(mpg ~ wt + hp, data = d[train_idx, ])
  
  # predict on test set and calculate RMSE
  pred <- predict(model, newdata = d[test_idx, ])
  fold_rmse[i] <- sqrt(mean((d$mpg[test_idx] - pred)^2))
}

cv_rmse <- mean(fold_rmse)
