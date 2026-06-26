# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
train_idx <- sample(nrow(d), 0.7 * nrow(d))
test_idx <- setdiff(1:nrow(d), train_idx)
model <- lm(mpg ~ wt + hp, data = d[train_idx, ])
predictions <- predict(model, newdata = d[test_idx, ])
test_rmse <- sqrt(mean((d[test_idx, "mpg"] - predictions)^2))
baseline_rmse <- sqrt(mean((d[test_idx, "mpg"] - mean(d[train_idx, "mpg"]))^2))
n_test <- nrow(d[test_idx, ])
