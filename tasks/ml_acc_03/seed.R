# Classify binary outcome 'big'
d <- iris
d$big <- as.integer(d$Sepal.Length > median(d$Sepal.Length))
model <- glm(big ~ Petal.Length + Petal.Width, data = d, family = binomial)
# (no held-out accuracy computed)
