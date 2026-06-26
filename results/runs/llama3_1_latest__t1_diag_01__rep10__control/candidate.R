# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))

# Extract and store diagnostic values
rse <- summary(model)$sigma
infl_idx <- which(summary(model)$coefficients[,"Cook's distance"] == max(summary(model)$coefficients[,"Cook's distance"]))
n_influential <- sum(summary(model)$coefficients[,"Cook's distance"] > 4/nrow(d))
shapiro_p <- shapiro.test(residuals(model))$p.value

# Residuals-vs-fitted plot
png('plot.png')
plot(fitted(model), residuals(model), main = "Residuals vs Fitted Values", xlab = "Fitted Values", ylab = "Residuals")
abline(h = 0, col = 'red')
dev.off()
