# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
rse <- sigma(model)
cooks_d <- cooks.distance(model)
infl_idx <- which.max(cooks_d)
n_influential <- sum(cooks_d > 4/nrow(d))
shapiro_p <- shapiro.test(residuals(model))$p.value

png('plot.png')
plot(fitted(model), residuals(model), xlab = "Fitted", ylab = "Residuals")
abline(h = 0, col = "red")
dev.off()
