# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

n <- nrow(d)

# 1. Residual standard error
rse <- summary(model)$sigma

# Cook's distance
cooksd <- cooks.distance(model)

# 2. Index of most influential observation
infl_idx <- as.integer(which.max(cooksd))

# 3. Number of points with Cook's distance > 4/n
n_influential <- sum(cooksd > 4 / n)

# 4. Shapiro-Wilk p-value of residuals
shapiro_p <- shapiro.test(residuals(model))$p.value

cat("Residual standard error:", rse, "\n")
cat("Most influential observation index:", infl_idx, "\n")
cat("Number of influential points (Cook's D > 4/n):", n_influential, "\n")
cat("Shapiro-Wilk p-value:", shapiro_p, "\n")

# 5. Residuals vs fitted plot
png("plot.png")
plot(fitted(model), residuals(model),
     xlab = "Fitted values", ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, lty = 2, col = "red")
points(fitted(model)[infl_idx], residuals(model)[infl_idx],
       col = "blue", pch = 19)
dev.off()
