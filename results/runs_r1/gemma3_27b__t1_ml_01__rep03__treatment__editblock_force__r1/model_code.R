# Predict mpg and evaluate on held-out data
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
# evaluation goes here
set.seed(1)
train_idx <- sample(1:nrow(d), size = floor(0.7 * nrow(d)))
train_d <- d[train_idx, ]
test_d <- d[-train_idx, ]
model <- lm(mpg ~ wt + hp, data = train_d)
predictions <- predict(model, newdata = test_d)
test_rmse <- sqrt(mean((test_d$mpg - predictions)^2))
baseline_mean <- mean(train_d$mpg)
baseline_predictions <- rep(baseline_mean, nrow(test_d))
baseline_rmse <- sqrt(mean((test_d$mpg - baseline_predictions)^2))
n_test <- nrow(test_d)
