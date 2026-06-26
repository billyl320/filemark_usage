# Cross-validated error for mtcars
set.seed(1)
d <- mtcars

# Implement 5-fold cross-validation by hand
n <- nrow(d)
k <- 5
folds <- sample(seq_len(n), size = k, replace = FALSE)

fold_rmse <- numeric(k)
cv_rmse <- rep(NA, k)

for (i in seq_along(folds)) {
  # train data for current fold
  train_idx <- setdiff(seq_len(n), folds[i])
  test_idx <- folds[i]
  
  # fit model to training data
  model <- lm(mpg ~ wt + hp, data = d[train_idx, ])
  
  # predict on test data
  predictions <- predict(model, newdata = d[test_idx, ])
  
  # compute RMSE for current fold
  fold_rmse[i] <- sqrt(mean((d$mpg[test_idx] - predictions)^2))
}

# compute overall cross-validated RMSE (mean of per-fold RMSEs)
cv_rmse <- mean(fold_rmse)

print(paste("Cross-validated RMSE:", cv_rmse))

summary(model)
