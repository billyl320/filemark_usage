# Linear modeling for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d) # added predictor 'hp'
model_summary <- summary(model)
print(model_summary)

# extract adjusted R-squared from model_summary
adj_r2 <- model_summary$r.sq[[3]]
print(paste("Adjusted R-squared: ", round(adj_r2, 4)))
