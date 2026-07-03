# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

# 1. Residual standard error (sigma)
rse <- summary(model)$sigma

# 2. Index of the most influential observation (by Cook's distance)
cd <- cooks.distance(model)
infl_idx <- which.max(cd)

# 3. Number of points with Cook's distance > 4/n
n <- nrow(d)
n_influential <- sum(cd > 4 / n)

# 4. Shapiro-Wilk p-value of the residuals
shapiro_p <- shapiro.test(residuals(model))$p.value

# 5. Base-R residuals-vs-fitted plot saved to plot.png
png('plot.png')
plot(fitted(model), residuals(model),
     xlab = "Fitted values",
     ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, lty = 2, col = "red")
dev.off()
