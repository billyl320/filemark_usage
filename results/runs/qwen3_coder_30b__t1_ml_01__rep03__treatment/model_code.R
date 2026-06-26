# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
train_indices <- sample(nrow(d), size = 0.7 * nrow(d))
train_data <- d[train_indices, ]
test_data <- d[-train_indices, ]

model <- lm(mpg ~ wt + hp, data = train_data)

# evaluation goes here
test_pred <- predict(model, newdata = test_data)
test_rmse <- sqrt(mean((test_data$mpg - test_pred)^2))

baseline_pred <- mean(train_data$mpg)
baseline_rmse <- sqrt(mean((test_data$mpg - baseline_pred)^2))

n_test <- nrow(test_data)
