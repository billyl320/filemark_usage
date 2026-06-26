# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
train_index <- sample(nrow(d), floor(0.7 * nrow(d)))
test_index <- setdiff(1:nrow(d), train_index)
d_train <- d[train_index, ]
d_test <- d[test_index, ]

model <- lm(mpg ~ wt + hp, data = d_train)

# prediction and evaluation
predictions <- predict(model, newdata = d_test)
test_rmse <- sqrt(mean((predictions - d_test$mpg)^2))
baseline_rmse <- sqrt(mean((mean(d_train$mpg) * rep(1, nrow(d_test))) - d_test$mpg)^2)
n_test <- nrow(d_test)

print(paste("Test RMSE:", test_rmse))
print(paste("Baseline RMSE:", baseline_rmse))
print(paste("Number of Test Observations:", n_test))
