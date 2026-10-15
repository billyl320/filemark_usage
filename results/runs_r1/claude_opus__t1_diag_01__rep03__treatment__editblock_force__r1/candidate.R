# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# Diagnostics
n <- nrow(d)
cd <- cooks.distance(model)
res <- residuals(model)

# Residual standard error (model sigma)
rse <- summary(model)$sigma

# Row index of the single most influential observation (max Cook's distance)
infl_idx <- unname(which.max(cd))

# Count of observations with Cook's distance exceeding 4/n
n_influential <- sum(cd > 4 / n)

# Shapiro-Wilk normality test on residuals
shapiro_p <- shapiro.test(res)$p.value

# Residuals-vs-fitted plot
png('plot.png')
plot(fitted(model), res,
     xlab = "Fitted values", ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, lty = 2, col = "red")
dev.off()
