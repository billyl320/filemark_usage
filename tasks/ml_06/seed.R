# Predict Sepal.Length and evaluate on held-out data
d <- iris
model <- lm(Sepal.Length ~ Petal.Length + Petal.Width, data = d)
# evaluation goes here
