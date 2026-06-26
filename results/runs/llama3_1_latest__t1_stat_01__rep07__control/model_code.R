# Linear modeling for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
model_summary <- summary(model)
adj_r2 <- summary(model)$r.squared
print(adj_r2)
