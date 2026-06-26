# Predict mpg and evaluate on held-out data
set.seed(1)
d <- mtcars
train_idx <- sample(nrow(d), 0.7 * nrow(d))
test_idx <- setdiff(1:nrow(d), train_idx)

model <- lm(mpg ~ wt + hp, data = d[train_idx, ])

# Compute baseline RMSE using training mean of response
baseline_rmse <- sqrt(mean((d$mpg[train_idx] - mean(d$mpg[train_idx]))^2))

# Fit model on train and compute test-set RMSE
test_rmse <- sqrt(mean((model$residuals)^2))
n_test <- length(test_idx)

print(paste("Test RMSE:", test_rmse))
print(paste("Baseline RMSE:", baseline_rmse))
print(paste("Number of Test Observations:", n_test))
