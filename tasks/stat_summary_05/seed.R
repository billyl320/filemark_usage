# Model and reporting for cars
d <- cars
model <- lm(dist ~ speed, data = d)
print(coef(model))
