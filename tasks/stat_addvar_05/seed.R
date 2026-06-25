# Fit a linear model for mtcars
d <- mtcars
model <- lm(qsec ~ wt, data = d)
print(coef(model))
