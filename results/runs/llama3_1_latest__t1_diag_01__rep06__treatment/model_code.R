# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

residuals <- residuals(model)
rse <- sqrt(sum(residuals^2) / (nrow(d) - length(coefficients(model))))
infl_idx <- which.max(cooks.distance(model))
n_influential <- sum(cooks.distance(model) > 4/nrow(d))
shapiro_p <- shapiro.test(residuals)$p.value

png('plot.png')
plot(fitted(model), residuals, main = "Residuals vs Fitted", xlab = "Fitted Values", ylab = "Residuals")
abline(h = 0, col = 'red')
dev.off()
