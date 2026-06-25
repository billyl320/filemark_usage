# Predict mpg and evaluate
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
# (no evaluation on held-out data)
