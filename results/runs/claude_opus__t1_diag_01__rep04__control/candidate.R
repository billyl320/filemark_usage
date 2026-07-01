# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

# 1. Residual standard error (sigma)
rse <- summary(model)$sigma

# Number of observations
n <- nrow(d)

# Cook's distance for each observation
cooks <- cooks.distance(model)

# 2. Index of the most influential observation (by Cook's distance)
infl_idx <- which.max(cooks)

# 3. Number of points with Cook's distance > 4/n
n_influential <- sum(cooks > 4 / n)

# 4. Shapiro-Wilk p-value of the residuals
shapiro_p <- shapiro.test(residuals(model))$p.value

# Print the computed diagnostics
cat("Residual standard error (rse):", rse, "\n")
cat("Most influential observation (infl_idx):", infl_idx,
    "-", names(infl_idx), "\n")
cat("Number of influential points (n_influential):", n_influential, "\n")
cat("Shapiro-Wilk p-value (shapiro_p):", shapiro_p, "\n")

# 5. Base-R residuals-vs-fitted plot saved to plot.png
png("plot.png")
plot(fitted(model), residuals(model),
     xlab = "Fitted values",
     ylab = "Residuals",
     main = "Residuals vs Fitted",
     pch = 19)
abline(h = 0, lty = 2, col = "red")
dev.off()
