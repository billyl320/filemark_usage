# Logistic-style model for binary outcome 'vs'
d <- mtcars
d$vs <- as.integer(d$vs)
model <- glm(vs ~ wt, data = d, family = gaussian)
print(coef(model))
