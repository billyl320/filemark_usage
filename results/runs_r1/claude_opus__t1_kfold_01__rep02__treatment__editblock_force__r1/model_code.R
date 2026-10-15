<<<<<<< SEARCH
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)
=======
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)
k <- 5
set.seed(1)
n <- nrow(d)
folds <- sample(rep(seq_len(k), length.out = n))
fold_rmse <- numeric(k)
for (i in seq_len(k)) {
  test_idx <- which(folds == i)
  train <- d[-test_idx, ]
  test <- d[test_idx, ]
  fit <- lm(mpg ~ wt + hp, data = train)
  pred <- predict(fit, newdata = test)
  fold_rmse[i] <- sqrt(mean((test$mpg - pred)^2))
}
cv_rmse <- mean(fold_rmse)
>>>>>>> REPLACE
