# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

k <- 5
n <- nrow(d)
fold_size <- floor(n / k)
folds <- sample(rep(1:k, length.out = n))
set.seed(1)

fold_rmse <- numeric(k)

for (i in 1:k) {
  train_data <- d[folds != i, ]
  test_data <- d[folds == i, ]
  
  model <- lm(mpg ~ wt + hp, data = train_data)
  predictions <- predict(model, newdata = test_data)
  
  rmse <- sqrt(mean((test_data$mpg - predictions)^2))
  fold_rmse[i] <- rmse
}

cv_rmse <- mean(fold_rmse)
