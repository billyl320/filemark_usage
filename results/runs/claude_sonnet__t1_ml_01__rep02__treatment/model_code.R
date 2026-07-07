# Predict mpg and evaluate on held-out data
d <- mtcars

set.seed(1)
n <- nrow(d)
train_idx <- sample(seq_len(n), size = round(0.7 * n))
train_data <- d[train_idx, ]
test_data <- d[-train_idx, ]

model <- lm(mpg ~ wt + hp, data = train_data)

preds <- predict(model, newdata = test_data)
test_rmse <- sqrt(mean((test_data$mpg - preds)^2))

baseline_pred <- mean(train_data$mpg)
baseline_rmse <- sqrt(mean((test_data$mpg - baseline_pred)^2))

n_test <- nrow(test_data)
