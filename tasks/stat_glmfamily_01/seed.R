# Logistic-style model for binary outcome 'am'
d <- mtcars
d$am <- as.integer(d$am)
model <- glm(am ~ hp, data = d, family = gaussian)
print(coef(model))
