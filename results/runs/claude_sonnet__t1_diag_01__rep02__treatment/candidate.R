# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

# Residual standard error (sigma)
rse <- summary(model)$sigma

# Cook's distance
cooksd <- cooks.distance(model)

# Row index of most influential observation
infl_idx <- as.integer(which.max(cooksd))

# Count observations exceeding 4/n threshold
n <- nrow(d)
n_influential <- sum(cooksd > 4 / n)

# Shapiro-Wilk normality test on residuals
shapiro_p <- shapiro.test(residuals(model))$p.value

# Residuals vs fitted plot
png('plot.png')
plot(fitted(model), residuals(model),
     xlab = "Fitted values", ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, lty = 2, col = "red")
dev.off()
