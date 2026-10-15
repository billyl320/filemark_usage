# Cross-validated error for mtcars
d <- mtcars
k <- 5
set.seed(1)
folds <- sample(rep(1:k, length.out = nrow(d)))
fold_rmse <- numeric(k)

for (i in 1:k) {
  train_data <- d[folds != i, ]
  test_data <- d[folds == i, ]
  
  model <- lm(mpg ~ wt + hp, data = train_data)
  predictions <- predict(model, newdata = test_data)
  
  fold_rmse[i] <- sqrt(mean((test_data$mpg - predictions)^2))
}

cv_rmse <- mean(fold_rmse)
