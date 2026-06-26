# Cross-validated error for mtcars
d <- mtcars

# Set seed for reproducibility
set.seed(1)

# Initialize variables to store results
k <- 0
fold_rmse <- numeric(5)
cv_rmse <- 0

# Hand-code 5-fold CV
folds <- split(d, cut(seq_along(d$mpg), breaks = 5, include.lowest = TRUE))
for (i in seq(along = folds)) {
  # Fit model to current fold
  k <- i
  fit <- lm(mpg ~ wt + hp, data = folds[[i]])
  
  # Predict and compute RMSE for current fold
  pred <- predict(fit)
  resid <- residuals(fit)
  rmse <- sqrt(mean(resid^2))
  
  # Store per-fold RMSE in vector
  fold_rmse[k] <- rmse
  
  # Print progress (optional)
  cat("Fold", k, "RMSE:", round(rmse, 3), "\n")
}

# Compute mean of per-fold RMSEs
cv_rmse <- mean(fold_rmse)

# Print final result
cat("Mean CV RMSE:", round(cv_rmse, 3), "\n")

# Summary of model fits (optional)
summary(fit)
