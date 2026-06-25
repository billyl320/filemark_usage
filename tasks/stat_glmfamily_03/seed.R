# Logistic-style model for binary outcome 'big'
d <- iris
d$big <- as.integer(d$Sepal.Length > median(d$Sepal.Length))
model <- glm(big ~ Petal.Length, data = d, family = gaussian)
print(coef(model))
