# Linear modeling for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
model_summary <- summary(model)
print(model_summary)

adj_r2 <- summary(model)$r.squared[[1]]
print(paste("Adjusted R-squared: ", round(adj_r2, 4)))
