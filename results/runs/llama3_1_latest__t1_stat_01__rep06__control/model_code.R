# Linear modeling for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
model_summary <- summary(model)
print(model_summary)

# Extract and print the model's adjusted R-squared value
adj_r2 <- summary(model)$r.sq[2]
print(adj_r2)
