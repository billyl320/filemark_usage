# Linear modeling for airquality
d <- airquality

model <- lm(Wind ~ Temp + Solar.R, data = d)  # Added 'Solar.R' to the formula
model_summary <- summary(model)
print(model_summary)

adj_r2 <- round(summary(model)$r.squared, digits=3)
cat("Adjusted R-squared:", adj_r2, "\n")

# Save model summary and adjusted R-squared for further use
save(model_summary, file = "model_summary.RData")
save(adj_r2, file = "adj_r2.RData")
