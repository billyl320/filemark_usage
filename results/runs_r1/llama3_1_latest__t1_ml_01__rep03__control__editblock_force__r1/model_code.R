# Predict mpg and evaluate on held-out data
set.seed(1)
d <- mtcars
train_idx <- sample(nrow(d), 0.7 * nrow(d))
test_idx <- setdiff(1:nrow(d), train_idx)

model <- lm(mpg ~ wt + hp, data = d[train_idx, ])
test_rmse <- sqrt(mean((residuals(model))^2))

baseline_rmse <- sqrt(mean((mean(d$mpg) - mean(d[train_idx, ]$mpg))^2))
n_test <- length(test_idx)
