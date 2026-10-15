<<<<<<< SEARCH
# Predict mpg and evaluate on held-out data
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
# evaluation goes here
=======
# Predict mpg and evaluate on held-out data
set.seed(1)
d <- mtcars
n <- nrow(d)
train_idx <- 1:floor(0.7 * n)
train <- d[train_idx, ]
test <- d[-train_idx, ]
model <- lm(mpg ~ wt + hp, data = train)
predictions <- predict(model, newdata = test)
test_rmse <- sqrt(mean((test$mpg - predictions)^2))
baseline_rmse <- sqrt(mean((test$mpg - mean(train$mpg))^2))
n_test <- nrow(test)
>>>>>>> REPLACE
