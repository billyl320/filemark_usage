set.seed(1)
d <- trees
# Split data into train and test sets
train_idx <- sample(nrow(d), 0.7 * nrow(d))
test_idx <- setdiff(1:nrow(d), train_idx)
train_d <- d[train_idx, ]
test_d <- d[test_idx, ]

# Fit model on training data
model <- lm(Volume ~ Girth + Height, data = train_d)

# Predict on test set and compute RMSE
predictions <- predict(model, newdata = test_d)
test_rmse <- sqrt(mean((test_d$Volume - predictions)^2))

# Compute baseline RMSE using training mean of response
baseline_rmse <- sqrt(mean((train_d$Volume - mean(train_d$Volume))^2))

# Store number of test observations
n_test <- nrow(test_d)

print(paste("Test RMSE:", round(test_rmse, 3)))
print(paste("Baseline RMSE:", round(baseline_rmse, 3)))
print(paste("Number of test observations:", n_test))
