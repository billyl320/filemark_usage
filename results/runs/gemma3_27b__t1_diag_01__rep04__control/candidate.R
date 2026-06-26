# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))

# Store the residual standard error (sigma)
rse <- summary(model)$sigma

# Calculate Cook's distance
cooks.distance <- cooks.distance(model)

# Store the index of the most influential observation (by Cook's distance)
infl_idx <- which.max(cooks.distance)

# Store in 'n_influential' the number of points with Cook's distance > 4/n
n <- nrow(d)
n_influential <- sum(cooks.distance > 4/n)

# Store the Shapiro-Wilk p-value of the residuals
shapiro_p <- shapiro.test(residuals(model))$p.value

# Make a residuals-vs-fitted plot
png('plot.png')
plot(fitted(model), residuals(model),
     xlab = "Fitted values",
     ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, col = "red")
dev.off()
