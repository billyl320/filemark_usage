# Cross-validated error for mtcars
d <- mtcars

# Set seed for reproducibility
set.seed(1)

# Number of folds
k <- 5

# Create a vector to store the indices for each fold
fold_indices <- cut(seq_len(nrow(d)), breaks = k, labels = FALSE)

# Initialize a vector to store RMSEs for each fold
fold_rmse <- numeric(k)

# Perform 5-fold cross-validation
for (i in 1:k) {
  # Split data into training and validation sets
  train_indices <- which(fold_indices != i)
  val_indices <- which(fold_indices == i)
  
  train_data <- d[train_indices, ]
  val_data <- d[val_indices, ]
  
  # Fit the model on the training set
  model <- lm(mpg ~ wt + hp, data = train_data)
  
  # Predict on the validation set
  predictions <- predict(model, newdata = val_data)
  
  # Calculate RMSE for this fold
  rmse <- sqrt(mean((predictions - val_data$mpg)^2))
  fold_rmse[i] <- rmse
}

# Calculate the mean of the per-fold RMSEs
cv_rmse <- mean(fold_rmse)

# Print the cross-validated RMSE
print(cv_rmse)
