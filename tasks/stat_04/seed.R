# Linear modeling for airquality
d <- airquality
model <- lm(Ozone ~ Wind, data = d)
print(coef(model))
