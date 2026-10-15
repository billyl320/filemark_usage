<<<<<<< SEARCH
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
adj_r2 <- model_summary$adj.r.squared
>>>>>>> REPLACE
