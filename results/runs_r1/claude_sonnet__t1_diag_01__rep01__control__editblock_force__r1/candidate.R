# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below
rse <- summary(model)$sigma

cooks <- cooks.distance(model)
infl_idx <- as.integer(which.max(cooks))
n <- nrow(d)
n_influential <- sum(cooks > 4 / n)

shapiro_p <- shapiro.test(residuals(model))$p.value

png("plot.png")
plot(fitted(model), residuals(model),
     xlab = "Fitted values", ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, lty = 2)
dev.off()
