# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

# residual standard error (the model's sigma)
rse <- summary(model)$sigma

# Cook's distance for influence diagnostics
cd <- cooks.distance(model)
n <- nrow(d)

# row index of the single most influential observation
infl_idx <- unname(which.max(cd))

# count observations whose Cook's distance exceeds 4/n
n_influential <- sum(cd > 4 / n)

# Shapiro-Wilk normality test on the residuals
shapiro_p <- shapiro.test(residuals(model))$p.value

# residuals-vs-fitted plot saved to plot.png
png('plot.png')
plot(fitted(model), residuals(model),
     xlab = "Fitted values", ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, lty = 2)
dev.off()
