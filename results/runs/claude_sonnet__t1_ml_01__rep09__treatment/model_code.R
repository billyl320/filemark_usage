# Predict mpg and evaluate on held-out data
d <- mtcars
set.seed(1)
n <- nrow(d)
train_idx <- sample(seq_len(n), size = round(0.7 * n))
train_d <- d[train_idx, ]
test_d <- d[-train_idx, ]

model <- lm(mpg ~ wt + hp, data = train_d)

# evaluation
preds <- predict(model, newdata = test_d)
test_rmse <- sqrt(mean((test_d$mpg - preds)^2))

train_mean <- mean(train_d$mpg)
baseline_rmse <- sqrt(mean((test_d$mpg - train_mean)^2))

n_test <- nrow(test_d)
