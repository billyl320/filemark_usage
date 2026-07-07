# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))

# 1. Residual standard error (sigma)
rse <- summary(model)$sigma

# 2. Index of most influential observation by Cook's distance
cooksd <- cooks.distance(model)
infl_idx <- as.integer(which.max(cooksd))

# 3. Number of points with Cook's distance > 4/n
n <- nrow(d)
n_influential <- sum(cooksd > 4 / n)

# 4. Shapiro-Wilk p-value of the residuals
shapiro_p <- shapiro.test(residuals(model))$p.value

print(rse)
print(infl_idx)
print(n_influential)
print(shapiro_p)

# 5. Residuals vs fitted plot
png('plot.png')
plot(fitted(model), residuals(model),
     xlab = "Fitted values", ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, lty = 2, col = "gray")
lines(lowess(fitted(model), residuals(model)), col = "red")
dev.off()
