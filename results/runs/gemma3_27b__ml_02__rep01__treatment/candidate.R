# Predict Volume and evaluate on held-out data
d <- trees
set.seed(1)

# Split data
n <- nrow(d)
train_size <- floor(0.7 * n)
train_index <- sample(seq_len(n), size = train_size)
train_data <- d[train_index, ]
test_data <- d[-train_index, ]

# Fit model on training data
model <- lm(Volume ~ Girth + Height, data = train_data)

# Predict on test data
predictions <- predict(model, newdata = test_data)

# Calculate RMSE
test_rmse <- sqrt(mean((test_data$Volume - predictions)^2))

# Calculate baseline RMSE
mean_volume <- mean(train_data$Volume)
baseline_predictions <- rep(mean_volume, nrow(test_data))
baseline_rmse <- sqrt(mean((test_data$Volume - baseline_predictions)^2))

# Store number of test observations
n_test <- nrow(test_data)

# Print results (optional, but good for verification)
cat("Test RMSE:", test_rmse, "\n")
cat("Baseline RMSE:", baseline_rmse, "\n")
cat("Number of test observations:", n_test, "\n")
