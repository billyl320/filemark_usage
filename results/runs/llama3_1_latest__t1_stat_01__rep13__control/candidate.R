# Linear modeling for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
model_summary <- summary(model)
print(model_summary)

# Extract and store the model's adjusted R-squared in a variable named 'adj_r2'
adj_r2 <- summary(model)$r.sq

cat("Adjusted R-squared: ", adj_r2, "\n")
