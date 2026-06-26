# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)  # for reproducibility
train_size <- floor(nrow(d) * 0.7)
test_size <- nrow(d) - train_size
train_index <- sample(1:nrow(d), train_size, replace = FALSE)
test_index <- setdiff(1:nrow(d), train_index)
d_train <- d[train_index, ]
d_test <- d[test_index, ]

model <- lm(mpg ~ wt + hp, data = d_train)

# prediction and evaluation
y_pred <- predict(model, newdata = d_test)
y_true <- d_test$mpg
rmse <- sqrt(mean((y_pred - y_true)^2))
test_rmse <- rmse

baseline_mean <- mean(d_train$mpg)
y_pred_baseline <- rep(baseline_mean, nrow(d_test))
rmse_baseline <- sqrt(mean((y_pred_baseline - y_true)^2))
baseline_rmse <- rmse_baseline

n_test <- nrow(d_test)

print(paste("Test RMSE:", test_rmse))
print(paste("Baseline RMSE:", baseline_rmse))
print(paste("Number of test-set observations:", n_test))
