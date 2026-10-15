# Linear modeling for mtcars
d <- mtcars
model <- lm(mpg ~ wt, data = d)
print(coef(model))
=======
# Linear modeling for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
model_summary <- summary(model)
print(model_summary)
adj_r2 <- summary(model)$adj.r.squared
print(adj_r2)
>>>>>>> REPLACE
