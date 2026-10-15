# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
train_idx <- sample(seq_len(nrow(d)), size = floor(0.7 * nrow(d)))
train <- d[train_idx, ]
test <- d[-train_idx, ]
n_test <- nrow(test)
model <- lm(mpg ~ wt + hp, data = train)
preds <- predict(model, newdata = test)
test_rmse <- sqrt(mean((test$mpg - preds)^2))
baseline_rmse <- sqrt(mean((test$mpg - mean(train$mpg))^2))
