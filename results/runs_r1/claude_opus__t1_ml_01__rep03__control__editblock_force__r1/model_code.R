<<<<<<< SEARCH
model <- lm(mpg ~ wt + hp, data = d)
=======
set.seed(1)
n <- nrow(d)
train_idx <- sample(seq_len(n), size = floor(0.7 * n))
train <- d[train_idx, ]
test <- d[-train_idx, ]
model <- lm(mpg ~ wt + hp, data = train)
>>>>>>> REPLACE
<<<<<<< SEARCH
# evaluation goes here
=======
pred <- predict(model, newdata = test)
test_rmse <- sqrt(mean((test$mpg - pred)^2))
baseline_rmse <- sqrt(mean((test$mpg - mean(train$mpg))^2))
n_test <- nrow(test)
>>>>>>> REPLACE
