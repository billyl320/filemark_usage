# Cross-validated error for mtcars
d <- mtcars
# build a model of mpg ~ wt + hp and evaluate it by 5-fold CV
# (base R only; do not use any CV package)

set.seed(1)
k <- 5
n <- nrow(d)
fold_rmse <- numeric(k)

# Create fold indices
indices <- sample(1:n, n)
folds <- cut(indices, breaks = k, labels = FALSE)

# Perform cross-validation
for(i in 1:k) {
  # Create train and test sets
  test_indices <- which(folds == i)
  train_data <- d[-test_indices, ]
  test_data <- d[test_indices, ]
  
  # Fit model and make predictions
  model <- lm(mpg ~ wt + hp, data = train_data)
  predictions <- predict(model, newdata = test_data)
  
  # Calculate RMSE for this fold
  rmse <- sqrt(mean((test_data$mpg - predictions)^2))
  fold_rmse[i] <- rmse
}

# Calculate overall CV RMSE
cv_rmse <- mean(fold_rmse)
