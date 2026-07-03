# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))

# add diagnostics below

# Residual standard error (sigma)
rse <- summary(model)$sigma
print(rse)

# Cook's distance diagnostics
cooks_d <- cooks.distance(model)

# Most influential observation
infl_idx <- as.integer(which.max(cooks_d))
print(infl_idx)

# Count of influential observations (threshold 4/n)
n <- nrow(d)
n_influential <- sum(cooks_d > 4 / n)
print(n_influential)

# Shapiro-Wilk normality test on residuals
shapiro_p <- shapiro.test(resid(model))$p.value
print(shapiro_p)

# Residuals-vs-fitted plot
png('plot.png')
plot(fitted(model), resid(model),
     main = "Residuals vs Fitted",
     xlab = "Fitted values",
     ylab = "Residuals",
     pch = 19)
abline(h = 0, lty = 2, col = "red")
dev.off()
