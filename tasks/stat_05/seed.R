# Linear modeling for mtcars
d <- mtcars
model <- lm(qsec ~ wt, data = d)
print(coef(model))
