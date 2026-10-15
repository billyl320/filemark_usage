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
folds <- sample(rep(1:k, length.out = n))

fold_rmse <- numeric(k)
for (i in 1:k) {
  train <- d[folds != i, ]
  test <- d[folds == i, ]
  fit <- lm(mpg ~ wt + hp, data = train)
  pred <- predict(fit, newdata = test)
  fold_rmse[i] <- sqrt(mean((test$mpg - pred)^2))
}

cv_rmse <- mean(fold_rmse)
>>>>>>> REPLACE
