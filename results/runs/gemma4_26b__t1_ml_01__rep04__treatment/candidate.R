# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
train_idx <- sample(seq_len(nrow(d)), size = floor(0.7 * nrow(d)))
d_train <- d[train_idx, ]
d_test <- d[-train_idx, ]

model <- lm(mpg ~ wt + hp, data = d_train)

# evaluation goes here
predictions <- predict(model, newdata = d_test)
test_rmse <- sqrt(mean((d_test$mpg - predictions)^2))
baseline_rmse <- sqrt(mean((d_test$mpg - mean(d_train$mpg))^2))
n_test <- nrow(d_test)
