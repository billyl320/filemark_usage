# Cross-validated error for mtcars
d <- mtcars
set.seed(1)
k <- 5
fold_rmse <- rep(NA, k)

for (i in 1:k) {
  idx <- sample(nrow(d), nrow(d), replace = FALSE)
  train_idx <- idx[-i]
  test_idx <- idx[i]
  d_train <- d[train_idx, ]
  d_test <- d[test_idx, ]
  model <- lm(mpg ~ wt + hp, data = d_train)
  pred <- predict(model, newdata = d_test)
  fold_rmse[i] <- sqrt(mean((d_test$mpg - pred)^2))
}

cv_rmse <- mean(fold_rmse)
summary(lm(mpg ~ wt + hp, data = d))
