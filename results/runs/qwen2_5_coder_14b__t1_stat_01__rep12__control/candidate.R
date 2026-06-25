# Linear modeling for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(coef(model))

model_summary <- summary(model)
print(model_summary)

adj_r2 <- model_summary$adj.r.squared
print(adj_r2)
