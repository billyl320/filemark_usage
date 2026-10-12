# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

k <- 5
set.seed(1)
indices <- sample(1:nrow(d))
folds <- rep(1:k, length.out = nrow(d))
fold_rmse <- numeric(k)

for (i in 1:k) {
  train_idx <- indices[folds != i]
  test_idx <- indices[folds == i]
  
  train_data <- d[train_idx, ]
  test_data <- d[test_idx, ]
  
  model <- lm(mpg ~ wt + hp, data = train_data)
  predictions <- predict(model, newdata = test_data)
  
  fold_rmse[i] <- sqrt(mean((test_data$mpg - predictions)^2))
}

cv_rmse <- mean(fold_rmse)
