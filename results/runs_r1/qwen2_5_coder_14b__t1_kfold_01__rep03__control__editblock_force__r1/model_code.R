<<<<<<< SEARCH
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)
=======
set.seed(1)
k <- 5
fold_rmse <- numeric(k)
n <- nrow(d)
indices <- sample(rep(1:k, length.out = n))
for (i in 1:k) {
  train_data <- d[indices != i, ]
  test_data <- d[indices == i, ]
  model <- lm(mpg ~ wt + hp, data = train_data)
  predictions <- predict(model, newdata = test_data)
  residuals <- test_data$mpg - predictions
  fold_rmse[i] <- sqrt(mean(residuals^2))
}
cv_rmse <- mean(fold_rmse)
>>>>>>> REPLACE
