# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))

# Extract diagnostic values from summary
rse <- summary(model)$sigma
infl_idx <- which.max(summary(model)$coef[,"(Scaled) r"])
n_influential <- sum(summary(model)$coefficients[, "p"] < 4/summary(model)$df.residual + 1)
shapiro_p <- shapiro.test(resid(model))$p.value

# Residuals vs fitted plot
png('plot.png')
plot(fitted(model), resid(model))
abline(h = 0, col = 'red')
dev.off()
