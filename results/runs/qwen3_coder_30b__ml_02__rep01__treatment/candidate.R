# Predict Volume and evaluate on held-out data
set.seed(1)
d <- trees
n <- nrow(d)
train_idx <- 1:floor(0.7 * n)
train_data <- d[train_idx, ]
test_data <- d[-train_idx, ]
n_test <- nrow(test_data)

model <- lm(Volume ~ Girth + Height, data = train_data)

# Predict on test set
test_pred <- predict(model, newdata = test_data)

# Calculate RMSE for test set
test_rmse <- sqrt(mean((test_data$Volume - test_pred)^2))

# Calculate baseline RMSE (predicting training set mean)
train_mean <- mean(train_data$Volume)
baseline_pred <- rep(train_mean, n_test)
baseline_rmse <- sqrt(mean((test_data$Volume - baseline_pred)^2))
