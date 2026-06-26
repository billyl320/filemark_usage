set.seed(1)
d <- mtcars
n <- nrow(d)
k <- 5
folds <- sample(rep(1:k, length = n), replace = TRUE)

fold_rmse <- numeric(k)
for (i in 1:k) {
  train_idx <- d$folds != i
  test_idx <- d$folds == i
  train_data <- d[train_idx, ]
  test_data <- d[test_idx, ]
  model <- lm(mpg ~ wt + hp, data = train_data)
  fitted_values <- predict(model, newdata = test_data)
  residuals <- (test_data$mpg - fitted_values)^2
  fold_rmse[i] <- sqrt(mean(residuals))
}

cv_rmse <- mean(fold_rmse)
