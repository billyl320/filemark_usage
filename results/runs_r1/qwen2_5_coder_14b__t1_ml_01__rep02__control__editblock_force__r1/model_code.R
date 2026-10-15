<<<<<<< SEARCH
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
# evaluation goes here
=======
set.seed(1)
n <- nrow(d)
train_indices <- sample(seq_len(n), size = 0.7 * n)
train_data <- d[train_indices, ]
test_data <- d[-train_indices, ]

model <- lm(mpg ~ wt + hp, data = train_data)

predictions <- predict(model, newdata = test_data)
test_rmse <- sqrt(mean((test_data$mpg - predictions)^2))

baseline_predictions <- mean(train_data$mpg)
baseline_rmse <- sqrt(mean((test_data$mpg - baseline_predictions)^2))

n_test <- nrow(test_data)
>>>>>>> REPLACE
