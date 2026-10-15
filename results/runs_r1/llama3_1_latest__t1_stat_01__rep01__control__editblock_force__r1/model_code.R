# Linear modeling for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
<<<<<<<  print(coef(model))
=======
print(summary(model))
>>>>>>> REPLACE

model_summary <- summary(model)
print(model_summary)

adj_r2 <- model$coefficients[1]
print(paste("Adjusted R-squared:", adj_r2))
