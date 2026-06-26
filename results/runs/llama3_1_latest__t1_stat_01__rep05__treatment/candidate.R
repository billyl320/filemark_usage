# Linear modeling for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
model_summary <- summary(model)
print(model_summary)
adj_r2 <- round(summary(model)$r.squared[1], 4)
cat("Adjusted R-squared:", adj_r2, "\n")
