# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

rse <- sigma(model)
cooks_d <- cooks.distance(model)
infl_idx <- which.max(cooks_d)
n <- length(residuals(model))
n_influential <- sum(cooks_d > (4/n))
shapiro_p <- shapiro.test(residuals(model))$p.value

png('plot.png')
plot(model$fitted.values, residuals(model), xlab = "Fitted values", ylab = "Residuals")
abline(h = 0, col = "red")
dev.off()
