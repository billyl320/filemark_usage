# Predict Volume and evaluate on held-out data
d <- trees
set.seed(1)
idx <- sample(nrow(d), size = floor(0.7 * nrow(d)))
train <- d[idx, ]
test <- d[-idx, ]

model <- lm(Volume ~ Girth + Height, data = train)

preds <- predict(model, newdata = test)
test_rmse <- sqrt(mean((test$Volume - preds)^2))

baseline_rmse <- sqrt(mean((test$Volume - mean(train$Volume))^2))

n_test <- nrow(test)
