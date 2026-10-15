<<<<<<< SEARCH
# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)
=======
# Cross-validated error for mtcars
d <- mtcars
set.seed(1)
k <- 5
n <- nrow(d)
fold_rmse <- numeric(k)
indices <- sample(1:n, n)
folds <- cut(seq(1, n), breaks = k, labels = FALSE)
for (i in 1:k) {
  test_indices <- which(folds == i, arr.ind = TRUE)
  test_data <- d[test_indices, ]
  train_data <- d[-test_indices, ]
  model <- lm(mpg ~ wt + hp, data = train_data)
  predictions <- predict(model, newdata = test_data)
  rmse <- sqrt(mean((test_data$mpg - predictions)^2))
  fold_rmse[i] <- rmse
}
cv_rmse <- mean(fold_rmse)
>>>>>>> REPLACE
