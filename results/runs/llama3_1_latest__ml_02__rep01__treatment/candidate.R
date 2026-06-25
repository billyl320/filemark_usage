set.seed(1)
d <- trees
train_index <- sample(nrow(d), size = floor(0.7 * nrow(d)))
test_index <- setdiff(1:nrow(d), train_index)
d_train <- d[train_index, ]
d_test <- d[test_index, ]

model <- lm(Volume ~ Girth + Height, data = d_train)

predictions <- predict(model, newdata = d_test)
rmse_test <- sqrt(mean((predictions - d_test$Volume)^2))
test_rmse <- rmse_test

baseline_predictions <- rep(mean(d_train$Volume), nrow(d_test))
baseline_rmse <- sqrt(mean((baseline_predictions - d_test$Volume)^2))

n_test <- nrow(d_test)

cat("Test RMSE:", test_rmse, "\n")
cat("Baseline RMSE:", baseline_rmse, "\n")
cat("Number of Test Observations:", n_test, "\n")
