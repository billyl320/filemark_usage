# Fit a linear model for airquality
d <- airquality
model <- lm(Ozone ~ Wind, data = d)
print(coef(model))
