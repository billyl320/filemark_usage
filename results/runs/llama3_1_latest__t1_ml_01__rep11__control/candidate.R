# Predict mpg and evaluate on held-out data
set.seed(1)
d <- mtcars
train_index <- sample(nrow(d), 0.7 * nrow(d))
test_index <- setdiff(1:nrow(d), train_index)

model <- lm(mpg ~ wt + hp, data = d[train_index, ])

# compute baseline test RMSE using training mean of response
baseline_rmse <- sqrt(mean((d$mpg - mean(d$mpg))^2))

# fit model on train and evaluate on test
test_rmse <- sqrt(mean((predict(model, newdata = d[test_index, ]) - d$mpg[test_index])^2))
n_test <- nrow(d[test_index, ])

cat("Test RMSE:", test_rmse, "\n")
cat("Baseline RMSE:", baseline_rmse, "\n")
