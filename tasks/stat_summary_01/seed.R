# Model and reporting for mtcars
d <- mtcars
model <- lm(mpg ~ wt, data = d)
print(coef(model))
