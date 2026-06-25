# Linear modeling for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d) # added predictor 'hp'
model_summary <- summary(model)
print(model_summary)

adj_r2 <- model_summary$r.squared
cat("Adjusted R-squared:", adj_r2, "\n")
