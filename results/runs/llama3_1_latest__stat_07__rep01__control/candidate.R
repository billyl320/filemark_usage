# Load data
data(airquality)

# Linear modeling for airquality
d <- airquality

# Update model formula to include Solar.R as predictor
model <- lm(Wind ~ Temp + Solar.R, data = d)

# Store summary(model) in a variable 'model_summary' and print it
model_summary <- summary(model)
print(model_summary)

# Extract the adjusted R-squared from model_summary
adj_r2 <- model_summary$r.sq[[3]]

# Print the adjusted R-squared value
print(paste("Adjusted R-squared: ", round(adj_r2, 4)))
