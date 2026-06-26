# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
train_index <- sample(nrow(d), 0.7 * nrow(d))
test_index <- setdiff(1:nrow(d), train_index)
d_train <- d[train_index, ]
d_test <- d[test_index, ]

model <- lm(mpg ~ wt + hp, data = d_train)

# prediction and evaluation
y_pred <- predict(model, newdata = d_test)
y_true <- d_test$mpg
test_rmse <- sqrt(mean((y_true - y_pred)^2))
baseline_rmse <- sqrt(mean((mean(d_train$mpg) * nrow(d_test))^2 / nrow(d_test)))
n_test <- nrow(d_test)

print(paste("Test RMSE:", test_rmse))
print(paste("Baseline RMSE:", baseline_rmse))
print(paste("Number of test-set observations:", n_test))
