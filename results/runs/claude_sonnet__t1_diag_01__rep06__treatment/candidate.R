# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))

# add diagnostics below

# Residual standard error (sigma)
rse <- summary(model)$sigma

# Cook's distance diagnostics
cooksd <- cooks.distance(model)
infl_idx <- which.max(cooksd)

n <- nrow(d)
n_influential <- sum(cooksd > 4 / n)

# Shapiro-Wilk normality test on residuals
shapiro_p <- shapiro.test(residuals(model))$p.value

cat("Residual standard error:", rse, "\n")
cat("Most influential observation index:", infl_idx, "\n")
cat("Number of influential observations (Cook's D > 4/n):", n_influential, "\n")
cat("Shapiro-Wilk p-value:", shapiro_p, "\n")

# Residuals vs Fitted plot
png('plot.png')
plot(fitted(model), residuals(model),
     xlab = "Fitted values", ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, lty = 2, col = "red")
dev.off()
