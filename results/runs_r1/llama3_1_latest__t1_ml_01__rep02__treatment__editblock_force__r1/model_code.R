set.seed(1)
d <- mtcars
train_idx <- sample(nrow(d), floor(0.7 * nrow(d)))
test_idx <- setdiff(1:nrow(d), train_idx)
d_train <- d[train_idx, ]
d_test <- d[test_idx, ]

model <- lm(mpg ~ wt + hp, data = d_train)

y_pred <- predict(model, newdata = d_test)
test_rmse <- sqrt(mean((y_pred - d_test$mpg)^2))
baseline_y_pred <- rep(mean(d_train$mpg), nrow(d_test))
baseline_rmse <- sqrt(mean((baseline_y_pred - d_test$mpg)^2))

n_test <- nrow(d_test)

# evaluation goes here
