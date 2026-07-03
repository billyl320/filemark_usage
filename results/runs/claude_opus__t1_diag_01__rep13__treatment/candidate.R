# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

# Number of observations
n <- nrow(d)

# Comment 1: residual standard error (model's sigma)
rse <- summary(model)$sigma
cat("Residual standard error (rse):", rse, "\n")

# Cook's distance for all observations
cooks <- cooks.distance(model)

# Comment 2: row index of the single most influential observation
infl_idx <- which.max(cooks)
cat("Most influential observation index (infl_idx):", infl_idx, "\n")

# Comment 3: count observations with Cook's distance exceeding 4/n
n_influential <- sum(cooks > 4 / n)
cat("Number of influential observations (n_influential):", n_influential, "\n")

# Comment 4: Shapiro-Wilk normality test on residuals
shapiro_p <- shapiro.test(residuals(model))$p.value
cat("Shapiro-Wilk p-value (shapiro_p):", shapiro_p, "\n")

# Comment 5: residuals-vs-fitted plot saved to plot.png
png("plot.png")
plot(fitted(model), residuals(model),
     xlab = "Fitted values",
     ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, lty = 2, col = "red")
dev.off()
