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
fold_size <- n %/% k
if (n %% k != 0) fold_size <- fold_size + 1

# Perform cross-validation
for (i in 1:k) {
  # Determine test indices for this fold
  start_idx <- (i - 1) * fold_size + 1
  end_idx <- min(i * fold_size, n)
  test_indices <- indices[start_idx:end_idx]
  
  # Split data
  test_data <- d[test_indices, ]
  train_data <- d[-test_indices, ]
  
  # Fit model and predict
  model <- lm(mpg ~ wt + hp, data = train_data)
  predictions <- predict(model, newdata = test_data)
  
  # Calculate RMSE for this fold
  rmse <- sqrt(mean((test_data$mpg - predictions)^2))
  fold_rmse[i] <- rmse
}

cv_rmse <- mean(fold_rmse)
