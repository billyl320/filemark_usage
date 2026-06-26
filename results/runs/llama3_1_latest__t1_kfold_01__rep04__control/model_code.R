# Cross-validated error for mtcars
set.seed(1)
d <- mtcars
n <- nrow(d)
k <- 5
folds <- sample(seq_len(n), size = k, replace = FALSE)

fold_rmse <- numeric(k)

for (i in seq_len(k)) {
  idx <- d$mpg %in% folds[i]
  fold_model <- lm(mpg ~ wt + hp, data = d[idx, ])
  pred <- predict(fold_model, newdata = d[!idx, ])
  resids <- (d$mpg[!idx] - pred)^2
  fold_rmse[i] <- sqrt(sum(resids) / sum(!idx))
}

cv_rmse <- mean(fold_rmse)
