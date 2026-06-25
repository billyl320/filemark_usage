# Linear modeling for mtcars
d <- mtcars
model <- lm(mpg ~ disp, data = d)
print(coef(model))
