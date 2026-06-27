# Predict mpg and evaluate on held-out data
set.seed(1)
d <- mtcars

# 70/30 train/test split
train_idx <- sample(seq_len(nrow(d)), size = floor(0.7 * nrow(d)))
train_data <- d[train_idx, ]
test_data <- d[-train_idx, ]

model <- lm(mpg ~ wt + hp, data = train_data)

# evaluation goes here
predictions <- predict(model, newdata = test_data)
test_rmse <- sqrt(mean((test_data$mpg - predictions)^2))

train_mean <- mean(train_data$mpg)
baseline_rmse <- sqrt(mean((test_data$mpg - train_mean)^2))

n_test <- nrow(test_data)
