<<<<<<< model <- lm(mpg ~ wt + hp, data = d)
=======
set.seed(1)
n_total <- nrow(d)
n_train <- floor(n_total * 0.7)
train_indices <- sample(seq_len(n_total), size = n_train)
d_train <- d[train_indices, ]
d_test <- d[-train_indices, ]

model <- lm(mpg ~ wt + hp, data = d_train)

predictions <- predict(model, newdata = d_test)
test_rmse <- sqrt(mean((d_test$mpg - predictions)^2))

baseline_predictions <- mean(d_train$mpg)
baseline_rmse <- sqrt(mean((d_test$mpg - baseline_predictions)^2))

n_test <- nrow(d_test)
>>>>>>> REPLACE
