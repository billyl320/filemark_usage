# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below
rse <- model$sigma
cooks <- cooks.distance(model)
infl_idx <- which.max(cooks)
n_influential <- sum(cooks > 4/nrow(d))
shapiro_p <- shapiro.test(residuals(model))$p.value

png('plot.png')
plot(fitted(model), residuals(model), xlab = "Fitted Values", ylab = "Residuals")
abline(h = 0, col = "red")
dev.off()
