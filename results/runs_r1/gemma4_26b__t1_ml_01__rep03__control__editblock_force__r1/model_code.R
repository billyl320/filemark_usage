<<<<<< SEARCH
# Predict mpg and evaluate on held-out data
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
# evaluation goes here
=======
# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
train_idx <- sample(seq_len(nrow(d)), size = floor(0.7 * nrow(d)))
train_data <- d[train_idx, ]
test_data <- d[-train_idx, ]
model <- lm(mpg ~ wt + hp, data = train_data)
predictions <- predict(model, newdata = test_data)
test_rmse <- sqrt(mean((test_data$mpg - predictions)^2))
baseline_rmse <- sqrt(mean((test_data$mpg - mean(train_data$mpg))^2))
n_test <- nrow(test_data)
>>>>>> REPLACE
