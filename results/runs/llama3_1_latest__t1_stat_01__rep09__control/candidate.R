# Linear modeling for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
model_summary <- summary(model)
print(model_summary)

adj_r2 <- coef(summary(model))["(Intercept)", "R.squared"]
print(paste("Adjusted R-squared:", adj_r2))
