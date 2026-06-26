# Predict mpg and evaluate on held-out data
set.seed(1)
d <- mtcars
train_indices <- sample(1:nrow(d), 0.7 * nrow(d))
train <- d[train_indices, ]
test <- d[-train_indices, ]
model <- lm(mpg ~ wt + hp, data = train)
predictions <- predict(model, newdata = test)
test_rmse <- sqrt(mean((test$mpg - predictions)^2))
baseline_rmse <- sqrt(mean((test$mpg - mean(train$mpg))^2))
n_test <- nrow(test)
