# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below
rse <- summary(model)$sigma
infl_idx <- which.max(cooks.distance(model))
n <- length(d$mpg)
n_influential <- sum(cooks.distance(model) > 4/n)
shapiro_p <- shapiro.test(residuals(model))$p.value

png('plot.png')
plot(fitted(model), residuals(model),
     xlab = "Fitted values", ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, col = "red")
dev.off()
