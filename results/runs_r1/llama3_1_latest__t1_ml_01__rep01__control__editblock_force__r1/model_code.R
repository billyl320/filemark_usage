set.seed(1)
# Split dataset into train and test sets
train_size <- nrow(mtcars) * 0.7
train_idx <- sample(nrow(mtcars), train_size, replace = FALSE)
test_idx <- setdiff(seq_len(nrow(mtcars)), train_idx)

d_train <- mtcars[train_idx, ]
d_test <- mtcars[test_idx, ]

# Fit model on training data
model <- lm(mpg ~ wt + hp, data = d_train)

# Predict on test data and compute RMSE
test_pred <- predict(model, newdata = d_test)
test_rmse <- sqrt(mean((test_pred - d_test$mpg)^2))

# Compute baseline RMSE using training mean of response
baseline_rmse <- sqrt(mean((mean(d_train$mpg) - d_test$mpg)^2))

# Store number of test observations
n_test <- nrow(d_test)
