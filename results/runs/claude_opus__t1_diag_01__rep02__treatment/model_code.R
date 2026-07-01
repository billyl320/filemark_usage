# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

# Number of observations
n <- nrow(d)

# Comment 1: residual standard error (model sigma)
rse <- summary(model)$sigma
print(rse)

# Comment 2: row index of the single most influential observation (Cook's distance)
cd <- cooks.distance(model)
infl_idx <- unname(which.max(cd))
print(infl_idx)

# Comment 3: count observations whose Cook's distance exceeds 4/n
n_influential <- sum(cd > 4 / n)
print(n_influential)

# Comment 4: Shapiro-Wilk normality test on residuals
shapiro_p <- shapiro.test(residuals(model))$p.value
print(shapiro_p)

# Comment 5: residuals-vs-fitted plot saved to plot.png
png('plot.png')
plot(fitted(model), residuals(model),
     xlab = "Fitted values",
     ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, lty = 2, col = "red")
dev.off()
