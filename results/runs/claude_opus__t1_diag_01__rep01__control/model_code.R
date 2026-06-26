# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

# Number of observations
n <- nrow(d)

# 1. Residual standard error (sigma)
rse <- summary(model)$sigma
print(rse)

# Cook's distance for each observation
cooks <- cooks.distance(model)

# 2. Index of the most influential observation (by Cook's distance)
infl_idx <- which.max(cooks)
print(infl_idx)

# 3. Number of points with Cook's distance > 4/n
n_influential <- sum(cooks > 4 / n)
print(n_influential)

# 4. Shapiro-Wilk p-value of the residuals
shapiro_p <- shapiro.test(residuals(model))$p.value
print(shapiro_p)

# 5. Base-R residuals-vs-fitted plot saved to plot.png
png('plot.png')
plot(fitted(model), residuals(model),
     xlab = "Fitted values",
     ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, lty = 2, col = "red")
dev.off()
