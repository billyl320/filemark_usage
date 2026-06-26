# Linear modeling for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)  # Add 'hp' to the formula
model_summary <- summary(model)
print(model_summary)
adj_r2 <- model_summary$r.squared
print(paste("Adjusted R-squared: ", adj_r2))
