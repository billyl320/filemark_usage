# Linear modeling for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
<<<<<<< model_summary <- summary(model)
print(model_summary)
>>>>>>> REPLACE

<<<<<<< adj_r2 <- summary(model)$r.squared
print(adj_r2)
>>>>>>> REPLACE
