# Predict mpg and evaluate on held-out data
d <- mtcars

set.seed(1)
train_index <- sample(nrow(d), 0.7 * nrow(d))
test_index <- setdiff(1:nrow(d), train_index)

model <- lm(mpg ~ wt + hp, data = d[train_index, ])

# predict on test set
predictions <- predict(model, newdata = d[test_index, ])
test_rmse <- sqrt(mean((d$mpg[test_index] - predictions)^2))

# baseline RMSE: training-set mean of response
baseline_rmse <- sqrt(mean((d$mpg[train_index] - mean(d$mpg[train_index]))^2))

n_test <- nrow(d[test_index, ])

print(paste("Test RMSE:", test_rmse))
print(paste("Baseline RMSE:", baseline_rmse))
print(paste("Number of Test Set Observations:", n_test))
