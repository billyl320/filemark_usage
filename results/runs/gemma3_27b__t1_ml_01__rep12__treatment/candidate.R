# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
n <- nrow(d)
train_idx <- sample(1:n, size = floor(0.7 * n))
train_d <- d[train_idx, ]
test_d <- d[-train_idx, ]
n_test <- nrow(test_d)
model <- lm(mpg ~ wt + hp, data = train_d)
predictions <- predict(model, newdata = test_d)
test_rmse <- sqrt(mean((test_d$mpg - predictions)^2))
baseline_mean <- mean(train_d$mpg)
baseline_predictions <- rep(baseline_mean, n_test)
baseline_rmse <- sqrt(mean((test_d$mpg - baseline_predictions)^2))
