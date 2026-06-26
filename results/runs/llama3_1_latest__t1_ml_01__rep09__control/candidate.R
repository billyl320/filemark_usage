# Predict mpg and evaluate on held-out data
set.seed(1)
d <- mtcars
n_train <- floor(nrow(d) * 0.7)
train_idx <- sample(seq_len(nrow(d)), size = n_train, replace = FALSE)
test_idx <- setdiff(seq_len(nrow(d)), train_idx)

# Split data into training and test sets
d_train <- d[train_idx, ]
d_test <- d[test_idx, ]

model <- lm(mpg ~ wt + hp, data = d_train)

# Compute baseline RMSE using the mean of mpg on the training set
baseline_rmse <- sqrt(mean((coef(model)[1] + coef(model)[2]*d_train$wt + coef(model)[3]*d_train$hp - d_train$mpg)^2))

# Fit model and compute test-set RMSE
test_rmse <- sqrt(mean((predict(model, newdata = d_test) - d_test$mpg)^2))
n_test <- nrow(d_test)

print(paste("Test RMSE:", round(test_rmse, 4)))
print(paste("Baseline RMSE:", round(baseline_rmse, 4)))
