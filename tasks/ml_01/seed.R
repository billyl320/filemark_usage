# Predict mpg and evaluate on held-out data
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
# evaluation goes here
