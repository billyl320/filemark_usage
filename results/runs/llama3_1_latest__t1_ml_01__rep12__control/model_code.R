# Predict mpg and evaluate on held-out data
set.seed(1)
d <- mtcars
train_idx <- sample(nrow(d), 0.7 * nrow(d))
test_idx <- setdiff(1:nrow(d), train_idx)

train_data <- d[train_idx, ]
test_data <- d[test_idx, ]

model <- lm(mpg ~ wt + hp, data = train_data)
predictions <- predict(model, newdata = test_data)
rmse_test <- sqrt(mean((test_data$mpg - predictions)^2))
test_rmse <- rmse_test

mean_mpg_train <- mean(train_data$mpg)
baseline_rmse <- sqrt(mean((test_data$mpg - rep(mean_mpg_train, nrow(test_data)))^2))

n_test <- nrow(test_data)

print(paste("Test RMSE:", test_rmse))
print(paste("Baseline RMSE:", baseline_rmse))
print(paste("Number of Test Observations:", n_test))
