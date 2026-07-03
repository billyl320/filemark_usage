# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

n <- nrow(d)

# 1. Residual standard error (sigma)
rse <- summary(model)$sigma
cat("Residual standard error:", rse, "\n")

# 2. Index of most influential observation (by Cook's distance)
cooksd <- cooks.distance(model)
infl_idx <- which.max(cooksd)
cat("Most influential observation index:", infl_idx, "\n")

# 3. Number of points with Cook's distance > 4/n
n_influential <- sum(cooksd > 4 / n)
cat("Number of influential points (Cook's D > 4/n):", n_influential, "\n")

# 4. Shapiro-Wilk p-value of the residuals
shapiro_p <- shapiro.test(residuals(model))$p.value
cat("Shapiro-Wilk p-value:", shapiro_p, "\n")

# 5. Residuals vs fitted plot
png("plot.png")
plot(fitted(model), residuals(model),
     main = "Residuals vs Fitted",
     xlab = "Fitted values",
     ylab = "Residuals",
     pch = 19, col = "steelblue")
abline(h = 0, lty = 2, col = "red")
dev.off()
