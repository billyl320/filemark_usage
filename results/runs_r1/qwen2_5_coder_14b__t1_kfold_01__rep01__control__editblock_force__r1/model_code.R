# Cross-validated error for mtcars
d <- mtcars

set.seed(1)

# Hand-code 5-fold CV for lm(mpg ~ wt + hp)
k <- 5
fold_rmse <- numeric(k)
n <- nrow(d)
indices <- sample(rep(1:k, length.out=n))

for (i in 1:k) {
  test_indices <- which(indices == i)
  train_indices <- setdiff(1:n, test_indices)
  
  model <- lm(mpg ~ wt + hp, data=d[train_indices, ])
  predictions <- predict(model, newdata=d[test_indices, ])
  residuals <- d$mpg[test_indices] - predictions
  rmse <- sqrt(mean(residuals^2))
  
  fold_rmse[i] <- rmse
}

cv_rmse <- mean(fold_rmse)
