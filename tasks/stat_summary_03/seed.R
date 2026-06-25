# Model and reporting for airquality
d <- airquality
model <- lm(Temp ~ Wind, data = d)
print(coef(model))
