# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

set.seed(1)
k <- 5
n <- nrow(d)
folds <- sample(rep(1:k, length.out = n))

fold_rmse <- numeric(k)

for (i in 1:k) {
  train_data <- d[-which(folds == i), ]
  test_data <- d[which(folds == i), ]
  
  model <- lm(mpg ~ wt + hp, data = train_data)
  
  predictions <- predict(model, newdata = test_data)
  
  rmse <- sqrt(mean((predictions - test_data$mpg)^2))
  
  fold_rmse[i] <- rmse
}

cv_rmse <- mean(fold_rmse)
