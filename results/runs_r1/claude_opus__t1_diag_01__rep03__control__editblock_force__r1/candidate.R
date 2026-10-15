# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below
n <- nrow(d)

# 1. Residual standard error
rse <- summary(model)$sigma

# 2 & 3. Cook's distance diagnostics
cooks <- cooks.distance(model)
infl_idx <- which.max(cooks)
n_influential <- sum(cooks > 4 / n)

# 4. Shapiro-Wilk normality test on residuals
shapiro_p <- shapiro.test(residuals(model))$p.value

cat("Residual standard error:", rse, "\n")
cat("Most influential observation (Cook's distance):",
    names(infl_idx), "at index", infl_idx, "\n")
cat("Number of influential points (Cook's > 4/n):", n_influential, "\n")
cat("Shapiro-Wilk p-value:", shapiro_p, "\n")

# 5. Residuals-vs-fitted plot
png("plot.png")
plot(fitted(model), residuals(model),
     xlab = "Fitted values", ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, lty = 2, col = "red")
lines(lowess(fitted(model), residuals(model)), col = "blue")
dev.off()
