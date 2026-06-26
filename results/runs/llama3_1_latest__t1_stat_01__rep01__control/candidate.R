# Linear modeling for mtcars
d <- mtcars

# Add predictor 'hp' to the model 
model <- lm(mpg ~ wt + hp, data = d)

# Store summary(model) in a variable 'model_summary'
model_summary <- summary(model)
print(model_summary)

# Extract and store the model's adjusted R-squared in a variable named 'adj_r2'
adj_r2 <- summary(model)$r.sq
print(adj_r2)
