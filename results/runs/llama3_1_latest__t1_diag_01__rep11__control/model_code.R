# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# Extract diagnostic values from summary
rse <- summary(model)$sigma
infl_idx <- which(summary(model)$coefficients[,"p"] == min(summary(model)$coefficients[,"p"]))
n_influential <- sum(cooks.distance(model) > 4/nrow(d)/length(coef(model)))
shapiro_p <- shapiro.test(residuals(model))$p.value

# Residuals vs fitted plot
png('plot.png')
plot(fitted(model), residuals(model))
abline(h = 0, col = "red")
dev.off()
