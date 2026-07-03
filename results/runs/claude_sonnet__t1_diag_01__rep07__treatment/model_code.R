# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

# Residual standard error (sigma)
rse <- summary(model)$sigma

# Cook's distance diagnostics
cooks <- cooks.distance(model)
infl_idx <- as.integer(which.max(cooks))
n <- nrow(d)
n_influential <- sum(cooks > 4 / n)

# Shapiro-Wilk normality test on residuals
shapiro_p <- shapiro.test(residuals(model))$p.value

# Residuals vs fitted plot
png('plot.png')
plot(fitted(model), residuals(model),
     main = "Residuals vs Fitted",
     xlab = "Fitted values",
     ylab = "Residuals",
     pch = 19)
abline(h = 0, lty = 2, col = "red")
dev.off()

print(rse)
print(infl_idx)
print(n_influential)
print(shapiro_p)
