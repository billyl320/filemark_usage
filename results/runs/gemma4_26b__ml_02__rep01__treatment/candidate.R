# Predict Volume and evaluate on held-out data
d <- trees
set.seed(1)
train_idx <- sample(seq_len(nrow(d)), size = floor(0.7 * nrow(d)))
train_data <- d[train_idx, ]
test_data <- d[-train_idx, ]

model <- lm(Volume ~ Girth + Height, data = train_data)

predictions <- predict(model, newdata = test_data)
test_rmse <- sqrt(mean((test_data$Volume - predictions)^2))

train_mean <- mean(train_data$Volume)
baseline_rmse <- sqrt(mean((test_data$Volume - train_mean)^2))

n_test <- nrow(test_data)
