<<<<<<< SEARCH
model <- lm(mpg ~ wt + hp, data = d)
# evaluation goes here
=======
set.seed(1)
n <- nrow(d)
train_idx <- sample(seq_len(n), size = floor(0.7 * n))
train_data <- d[train_idx, ]
test_data <- d[-train_idx, ]

model <- lm(mpg ~ wt + hp, data = train_data)

pred <- predict(model, newdata = test_data)
test_rmse <- sqrt(mean((test_data$mpg - pred)^2))

train_mean <- mean(train_data$mpg)
baseline_rmse <- sqrt(mean((test_data$mpg - train_mean)^2))

n_test <- nrow(test_data)
>>>>>>> REPLACE
