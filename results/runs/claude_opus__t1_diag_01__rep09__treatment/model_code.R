# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

# Residual standard error (model sigma)
rse <- summary(model)$sigma

# Cook's distance
cooks <- cooks.distance(model)

# Row index of the single most influential observation
infl_idx <- which.max(cooks)

# Number of observations exceeding the 4/n threshold
n <- nrow(d)
n_influential <- sum(cooks > 4 / n)

# Shapiro-Wilk normality test on the residuals
shapiro_p <- shapiro.test(residuals(model))$p.value

# Residuals-vs-fitted plot saved to plot.png
png("plot.png")
plot(fitted(model), residuals(model),
     xlab = "Fitted values",
     ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, lty = 2, col = "red")
dev.off()

print(rse)
print(infl_idx)
print(n_influential)
print(shapiro_p)
