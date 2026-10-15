# Linear modeling for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
<<<<<<< 
print(coef(model))
=======
model_summary <- summary(model)
>>>>>>> REPLACE
print(model_summary)

adj_r2 <- summary(model)$r.squared
print(paste("Adjusted R-squared: ", round(adj_r2, 4)))
