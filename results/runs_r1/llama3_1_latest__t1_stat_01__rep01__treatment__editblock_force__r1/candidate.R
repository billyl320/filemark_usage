# Linear modeling for mtcars
d <- mtcars
model <- lm(mpg ~ wt, data = d)
print(adj_r2 <- model_summary$r.squared
print(paste("Adjusted R-squared:", round(adj_r2, 4))))
