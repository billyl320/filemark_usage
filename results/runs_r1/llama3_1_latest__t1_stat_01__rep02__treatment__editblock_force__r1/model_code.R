# Linear modeling for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
<<<<<<< model_summary <- summary(model)
print(coef(model))
>>>>>>> REPLACE
=======
model_summary <- summary(model)
>>>>>>> REPLACE
>>>>>>> REPLACE
>>>>>>> REPLACE
adj_r2 <- summary(model)$r.squared
print(paste("Adjusted R-squared:", adj_r2))
print(model_summary)
