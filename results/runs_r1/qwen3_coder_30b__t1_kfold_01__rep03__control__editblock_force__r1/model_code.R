<<<<<<< SEARCH
# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)
=======
# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)
set.seed(1)
k <- 5
n <- nrow(d)
fold_rmse <- numeric(k)
for(i in 1:k) {
  fold <- (1:n) %% k + 1
  test_idx <- which(fold == i)
  train_data <- d[-test_idx, ]
  test_data <- d[test_idx, ]
  model <- lm(mpg ~ wt + hp, data = train_data)
  pred <- predict(model, newdata = test_data)
  rmse <- sqrt(mean((test_data$mpg - pred)^2))
  fold_rmse[i] <- rmse
}
cv_rmse <- mean(fold_rmse)
>>>>>>> REPLACE
