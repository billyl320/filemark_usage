set.seed(1)
d <- mtcars
train_index <- sample(nrow(d), nrow(d)*0.7, replace = FALSE)
test_index <- setdiff(1:nrow(d), train_index)

model <- lm(mpg ~ wt + hp, data = d[train_index, ])

predictions <- predict(model, newdata = d[test_index, ])
test_rmse <- sqrt(mean((d[test_index, "mpg"] - predictions)^2))

baseline_predictions <- mean(d[train_index, "mpg"])
baseline_rmse <- sqrt(mean((d[test_index, "mpg"] - baseline_predictions)^2))
n_test <- nrow(d[test_index, ])

print(paste("Test RMSE: ", test_rmse))
print(paste("Baseline RMSE: ", baseline_rmse))
print(paste("Number of test-set observations: ", n_test))
