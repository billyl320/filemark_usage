# Linear modeling for iris
d <- iris
model <- lm(Sepal.Length ~ Petal.Length, data = d)
print(coef(model))
