# Cross-validated error for mtcars
set.seed(1)
d <- mtcars

# Hand-coded 5-fold CV for lm(mpg ~ wt + hp); store fold count in 'k'
n <- nrow(d)
fold_size <- floor(n / 5) * 5
k <- 0
fold_rmse <- numeric(5)

for (i in 1:5) {
  k <- i
  train_idx <- (1:n)[!(1:n %% fold_size == i)]
  test_idx <- which(1:n %% fold_size == i)
  d_train <- d[train_idx, ]
  d_test <- d[test_idx, ]
  
  # build model of mpg ~ wt + hp and evaluate it by CV
  mod <- lm(mpg ~ wt + hp, data = d_train)
  pred <- predict(mod, newdata = d_test)
  res <- d_test$mpg - pred
  
  rmse <- sqrt(mean(res^2))
  fold_rmse[k] <- rmse
}

# store mean of per-fold RMSEs in 'cv_rmse'
cv_rmse <- mean(fold_rmse)

print(cv_rmse)
