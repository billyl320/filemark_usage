# Linear modeling for airquality
d <- airquality
model <- lm(Wind ~ Temp, data = d)
print(coef(model))
