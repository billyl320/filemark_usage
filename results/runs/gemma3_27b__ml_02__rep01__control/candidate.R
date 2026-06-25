# Predict Volume and evaluate on held-out data
set.seed(1)
d <- trees
n <- nrow(d)
train_size <- floor(0.7 * n)
train_index <- sample(seq_len(n), size = train_size)
train_data <- d[train_index, ]
test_data <- d[-train_index, ]
n_test <- nrow(test_data)

model <- lm(Volume ~ Girth + Height, data = train_data)
predictions <- predict(model, newdata = test_data)
test_rmse <- sqrt(mean((test_data$Volume - predictions)^2))

baseline_mean <- mean(train_data$Volume)
baseline_predictions <- rep(baseline_mean, n_test)
baseline_rmse <- sqrt(mean((test_data$Volume - baseline_predictions)^2))
