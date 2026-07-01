# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

# Residual standard error (sigma)
rse <- summary(model)$sigma

# Cook's distance and most influential observation
cooks_d <- cooks.distance(model)
infl_idx <- as.integer(names(which.max(cooks_d)))

# Count observations exceeding 4/n threshold
n <- nrow(d)
n_influential <- sum(cooks_d > 4 / n)

# Shapiro-Wilk normality test on residuals
shapiro_p <- shapiro.test(residuals(model))$p.value

# Residuals vs fitted plot
png('plot.png')
plot(fitted(model), residuals(model),
     xlab = "Fitted values", ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, lty = 2, col = "red")
dev.off()

print(rse)
print(infl_idx)
print(n_influential)
print(shapiro_p)
