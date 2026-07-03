# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

# Residual standard error (sigma)
rse <- summary(model)$sigma

# Cook's distance
cooks <- cooks.distance(model)

# Most influential observation (row index)
infl_idx <- as.integer(which.max(cooks))

# Count observations exceeding 4/n threshold
n <- nrow(d)
n_influential <- sum(cooks > 4 / n)

# Shapiro-Wilk normality test on residuals
shapiro_p <- shapiro.test(residuals(model))$p.value

# Residuals vs Fitted plot
png('plot.png')
plot(fitted(model), residuals(model),
     xlab = "Fitted values", ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, lty = 2, col = "red")
dev.off()

cat("RSE:", rse, "\n")
cat("Most influential observation index:", infl_idx, "\n")
cat("Number of influential observations:", n_influential, "\n")
cat("Shapiro-Wilk p-value:", shapiro_p, "\n")
