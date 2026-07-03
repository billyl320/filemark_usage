# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

# Number of observations
n <- nrow(d)

# Residual standard error (model's sigma)
rse <- summary(model)$sigma

# Cook's distance for each observation
cd <- cooks.distance(model)

# Row index of the single most influential observation
infl_idx <- unname(which.max(cd))

# Count observations whose Cook's distance exceeds 4/n
n_influential <- sum(cd > 4 / n)

# Shapiro-Wilk normality test on the residuals; store the p-value
shapiro_p <- shapiro.test(residuals(model))$p.value

# Report diagnostics
cat("Residual standard error (rse):", rse, "\n")
cat("Most influential observation index (infl_idx):", infl_idx, "\n")
cat("Number of influential observations (n_influential):", n_influential, "\n")
cat("Shapiro-Wilk p-value (shapiro_p):", shapiro_p, "\n")

# Residuals-vs-fitted plot saved to plot.png
png('plot.png')
plot(fitted(model), residuals(model),
     xlab = "Fitted values",
     ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, lty = 2, col = "red")
dev.off()
