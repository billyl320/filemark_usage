# set seed for reproducibility
set.seed(1)

# split dataset into train and test sets (70% train, 30% test)
train_index <- sample(nrow(mtcars), 0.7 * nrow(mtcars))
test_index <- setdiff(1:nrow(mtcars), train_index)
d_train <- mtcars[train_index, ]
d_test <- mtcars[test_index, ]

# fit model on training data
model <- lm(mpg ~ wt + hp, data = d_train)

# predict on test set and compute RMSE
test_pred <- predict(model, newdata = d_test)
test_rmse <- sqrt(mean((test_pred - d_test$mpg)^2))

# baseline: use mean of response in training set
baseline_rmse <- sqrt(mean((mean(d_train$mpg) - d_test$mpg)^2))

# store number of test observations
n_test <- nrow(d_test)
