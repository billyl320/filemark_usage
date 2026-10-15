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
folds <- sample(rep(1:k, length.out = n))

fold_rmse <- numeric(k)

for (i in 1:k) {
  train_data <- d[folds != i, ]
  test_data <- d[folds == i, ]

  fit <- lm(mpg ~ wt + hp, data = train_data)
  preds <- predict(fit, newdata = test_data)

  fold_rmse[i] <- sqrt(mean((test_data$mpg - preds)^2))
}

cv_rmse <- mean(fold_rmse)
>>>>>>> REPLACE
