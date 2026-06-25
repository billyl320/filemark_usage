# Predict Volume and evaluate on held-out data
d <- trees
set.seed(1)

n <- nrow(d)
train_idx <- sample(seq_len(n), size = floor(0.7 * n))
train <- d[train_idx, ]
test <- d[-train_idx, ]

n_test <- nrow(test)

model <- lm(Volume ~ Girth + Height, data = train)

pred <- predict(model, newdata = test)
test_rmse <- sqrt(mean((test$Volume - pred)^2))

baseline_pred <- mean(train$Volume)
baseline_rmse <- sqrt(mean((test$Volume - baseline_pred)^2))
