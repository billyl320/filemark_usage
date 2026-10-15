<<<<<<< SEARCH
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
# evaluation goes here
=======
d <- mtcars
set.seed(1)
n <- nrow(d)
train_idx <- sample(seq_len(n), size = round(0.7 * n))
train <- d[train_idx, ]
test <- d[-train_idx, ]
n_test <- nrow(test)
model <- lm(mpg ~ wt + hp, data = train)
preds <- predict(model, newdata = test)
test_rmse <- sqrt(mean((test$mpg - preds)^2))
baseline_pred <- mean(train$mpg)
baseline_rmse <- sqrt(mean((test$mpg - baseline_pred)^2))
>>>>>>> REPLACE
