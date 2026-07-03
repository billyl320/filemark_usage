# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

rse <- summary(model)$sigma

cooksd <- cooks.distance(model)
infl_idx <- as.integer(which.max(cooksd))

n <- nrow(d)
n_influential <- sum(cooksd > 4 / n)

shapiro_p <- shapiro.test(residuals(model))$p.value

cat("Residual standard error:", rse, "\n")
cat("Most influential observation index:", infl_idx, "\n")
cat("Number of influential points (Cook's D > 4/n):", n_influential, "\n")
cat("Shapiro-Wilk p-value:", shapiro_p, "\n")

png('plot.png')
plot(fitted(model), residuals(model),
     xlab = "Fitted values", ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, lty = 2, col = "gray")
lines(lowess(fitted(model), residuals(model)), col = "red")
dev.off()
