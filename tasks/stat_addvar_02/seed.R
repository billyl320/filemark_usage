# Fit a linear model for mtcars
d <- mtcars
model <- lm(mpg ~ disp, data = d)
print(coef(model))
