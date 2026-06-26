# Cross-validated error for mtcars
set.seed(1)
d <- mtcars

# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV (base R only; do not use any CV package)
k <- 5 # number of folds
fold_rmse <- numeric(k) # per-fold test RMSEs
cv_rmse <- NA # overall cross-validated RMSE

# Split data into training and testing sets for each fold
for(i in 1:k){
  idx <- sample(1:nrow(d), nrow(d)/k)
  train_idx <- idx[-i]
  test_idx <- idx[i]
  
  # Fit model on training set
  model <- lm(mpg ~ wt + hp, data = d[train_idx,])
  
  # Predict on testing set and compute RMSE
  predictions <- predict(model, newdata = d[test_idx,])
  rmse <- sqrt(mean((predictions - d$mpg[test_idx])^2))
  fold_rmse[i] <- rmse
  
}

# Compute overall cross-validated RMSE (mean of per-fold RMSEs)
cv_rmse <- mean(fold_rmse)

print(paste("Cross-validated RMSE: ", cv_rmse))
