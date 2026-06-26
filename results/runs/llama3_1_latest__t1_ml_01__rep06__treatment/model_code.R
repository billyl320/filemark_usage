# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
index <- sample(nrow(d), 0.7 * nrow(d))
train <- d[index, ]
test <- d[-index, ]

model <- lm(mpg ~ wt + hp, data = train)

# predict on test set and store RMSE in 'test_rmse'
test_pred <- predict(model, newdata = test)
test_rmse <- sqrt(mean((test$mpg - test_pred)^2))

# baseline prediction: mean of training-set response
baseline_pred <- mean(train$mpg)
baseline_rmse <- sqrt(mean((train$mpg - rep(baseline_pred, nrow(train)))^2))
n_test <- nrow(test)

print(paste("Test RMSE:", test_rmse))
print(paste("Baseline RMSE:", baseline_rmse))
print(paste("Number of Test Observations:", n_test))
