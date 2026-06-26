# Predict mpg and evaluate on held-out data
set.seed(1)
d <- mtcars
train_idx <- sample(nrow(d), 0.7*nrow(d))
test_idx <- setdiff(1:nrow(d), train_idx)

model <- lm(mpg ~ wt + hp, data = d[train_idx, ])

# compute baseline test RMSE using training mean of response
baseline_rmse <- sqrt(mean((d$mpg - predict(model, newdata=d[test_idx, ]))^2))

# fit model on train set and store test-set RMSE in 'test_rmse'
model_train <- lm(mpg ~ wt + hp, data = d[train_idx, ])
test_rmse <- sqrt(mean((d$mpg[test_idx] - predict(model_train, newdata=d[test_idx, ]))^2))

n_test <- nrow(d[test_idx, ])

print(paste("Test RMSE:", test_rmse))
print(paste("Baseline Test RMSE:", baseline_rmse))
