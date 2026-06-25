# Cross-validated error for mtcars
d <- mtcars

# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

set.seed(1)
k <- 5
n <- nrow(d)
fold_indices <- sample(rep(1:k, length.out=n))
fold_rmse <- numeric(k)

for (i in 1:k) {
  test_set <- d[fold_indices == i, ]
  train_set <- d[fold_indices != i, ]
  
  model <- lm(mpg ~ wt + hp, data=train_set)
  predictions <- predict(model, newdata=test_set)
  rmse <- sqrt(mean((test_set$mpg - predictions)^2))
  fold_rmse[i] <- rmse
}

cv_rmse <- mean(fold_rmse)

# Output the cross-validated RMSE
print(cv_rmse)
