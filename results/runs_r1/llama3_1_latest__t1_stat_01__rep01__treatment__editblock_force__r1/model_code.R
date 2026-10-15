# Linear modeling for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
model_summary <- summary(model)
print(model_summary)

<<<<<<< SEARCH
coef(model)
=======
adj_r2 <- model_summary$r.squared
print(paste("Adjusted R-squared:", round(adj_r2, 4)))
>>>>>>> REPLACE
