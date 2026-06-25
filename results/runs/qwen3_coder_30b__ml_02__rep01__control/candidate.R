# Predict Volume and evaluate on held-out data
set.seed(1)
d <- trees
train_indices <- sample(1:nrow(d), 0.7 * nrow(d))
train <- d[train_indices, ]
test <- d[-train_indices, ]

model <- lm(Volume ~ Girth + Height, data = train)

# Predict on test set
test_predictions <- predict(model, newdata = test)

# Calculate test RMSE
test_rmse <- sqrt(mean((test$Volume - test_predictions)^2))

# Calculate baseline RMSE using training mean
train_mean <- mean(train$Volume)
baseline_predictions <- rep(train_mean, nrow(test))
baseline_rmse <- sqrt(mean((test$Volume - baseline_predictions)^2))

# Store number of test observations
n_test <- nrow(test)
