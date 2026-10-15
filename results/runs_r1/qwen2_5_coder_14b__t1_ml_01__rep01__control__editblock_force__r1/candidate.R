# Predict mpg and evaluate on held-out data
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
set.seed(1)
indices <- sample(1:nrow(d), size = 0.7 * nrow(d))
train <- d[indices, ]
test <- d[-indices, ]

model <- lm(mpg ~ wt + hp, data = train)

predictions <- predict(model, newdata = test)
test_rmse <- sqrt(mean((predictions - test$mpg)^2))

baseline_predictions <- mean(train$mpg)
baseline_rmse <- sqrt(mean((baseline_predictions - test$mpg)^2))

n_test <- nrow(test)
