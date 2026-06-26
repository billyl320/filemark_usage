# Predict mpg and evaluate on held-out data
set.seed(1)
d <- mtcars
train_idx <- sample(nrow(d), 0.7 * nrow(d))
test_idx <- setdiff(1:nrow(d), train_idx)

model <- lm(mpg ~ wt + hp, data = d[train_idx, ])

# baseline RMSE using training mean
baseline_rmse <- sqrt(mean((d$mpg - mean(d$mpg))^2))

# evaluate on held-out test data
test_rmse <- sqrt(mean((d[test_idx, ]$mpg - predict(model, newdata = d[test_idx, ]))^2))
n_test <- nrow(d[test_idx, ])

print(paste("Test RMSE:", test_rmse))
print(paste("Baseline RMSE:", baseline_rmse))
print(paste("Number of Test Observations:", n_test))
