# Predict mpg and evaluate on held-out data
set.seed(1)
d <- mtcars
train_idx <- sample(nrow(d), 0.7 * nrow(d))
test_idx <- setdiff(1:nrow(d), train_idx)
d_train <- d[train_idx, ]
d_test <- d[test_idx, ]

model <- lm(mpg ~ wt + hp, data = d_train)

# evaluation goes here
test_rmse <- sqrt(mean((residuals(model)[test_idx]^2)))
baseline_rmse <- sqrt(mean((mean(d_train$mpg) - d_test$mpg)^2))
n_test <- nrow(d_test)
