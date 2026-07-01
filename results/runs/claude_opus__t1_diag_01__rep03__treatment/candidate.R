# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

# Residual standard error (model's sigma)
rse <- summary(model)$sigma
print(rse)

# Cook's distance
cooks <- cooks.distance(model)

# Row index of the single most influential observation
infl_idx <- which.max(cooks)
print(infl_idx)

# Number of observations with Cook's distance exceeding 4/n
n <- nrow(d)
n_influential <- sum(cooks > 4 / n)
print(n_influential)

# Shapiro-Wilk normality test on the residuals
shapiro_p <- shapiro.test(residuals(model))$p.value
print(shapiro_p)

# Residuals-vs-fitted plot saved to plot.png
png('plot.png')
plot(fitted(model), residuals(model),
     xlab = "Fitted values",
     ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, lty = 2, col = "red")
dev.off()
