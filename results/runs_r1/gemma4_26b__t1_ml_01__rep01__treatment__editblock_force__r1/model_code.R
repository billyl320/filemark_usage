<<<<<< SEARCH
model <- lm(mpg ~ wt + hp, data = d)
# evaluation goes here
=======
set.seed(1)
train_idx <- sample(seq_len(nrow(d)), size = floor(0.7 * nrow(d)))
test_idx <- setdiff(seq_len(nrow(d)), train_idx)
train_data <- d[train_idx, ]
test_data <- d[test_idx, ]
model <- lm(mpg ~ wt + hp, data = train_data)
predictions <- predict(model, newdata = test_data)
test_rmse <- sqrt(mean((test_data$mpg - predictions)^2))
baseline_rmse <- sqrt(mean((test_data$mpg - mean(train_data$mpg))^2))
n_test <- length(test_idx)
>>>>>>> REPLACE
