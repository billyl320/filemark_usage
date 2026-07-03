# Predict mpg and evaluate on held-out data
d <- mtcars

set.seed(1)
n <- nrow(d)
train_idx <- sample(seq_len(n), size = round(0.7 * n))

train <- d[train_idx, ]
test <- d[-train_idx, ]

model <- lm(mpg ~ wt + hp, data = train)

# evaluation goes here
preds <- predict(model, newdata = test)
test_rmse <- sqrt(mean((test$mpg - preds)^2))

baseline_pred <- mean(train$mpg)
baseline_rmse <- sqrt(mean((test$mpg - baseline_pred)^2))

n_test <- nrow(test)

cat("Test RMSE:", test_rmse, "\n")
cat("Baseline RMSE:", baseline_rmse, "\n")
cat("N test:", n_test, "\n")
