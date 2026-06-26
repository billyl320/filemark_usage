# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))

# Extract diagnostic measures from summary(model)
rse <- summary(model)$sigma
infl_idx <- which.max(summary(model)$coefficients[2:nrow(summary(model))[, "Std. Error"]^2 / (1 - hatvalues(model))^2])
n_influential <- sum(cooks.distance(model) > 4/nrow(d)/length(colnames(d)))
shapiro_p <- shapiro.test(residuals(model))$p.value

# Residuals vs fitted plot
png('plot.png')
plot(fitted(model), residuals(model))
abline(h = 0, col = 'red')
dev.off()
