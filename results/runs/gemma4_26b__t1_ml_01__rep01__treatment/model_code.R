# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
n <- nrow(d)
train_idx <- sample(seq_len(n), size = floor(0.7 * n))
test_idx <- setdiff(seq_len(n), train_idx)
train_data <- d[train_idx, ]
test_data <- d[test_idx, ]

model <- lm(mpg ~ wt + hp, data = train_data)

predictions <- predict(model, newdata = test_data)
test_rmse <- sqrt(mean((test_data$mpg - predictions)^2))

train_mean <- mean(train_data$mpg)
baseline_rmse <- sqrt(mean((test_data$mpg - train_mean)^2))

n_test <- nrow(test_data)
