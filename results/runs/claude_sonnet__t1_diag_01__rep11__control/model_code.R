# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

n <- nrow(d)

rse <- summary(model)$sigma

cooksd <- cooks.distance(model)
infl_idx <- as.integer(names(which.max(cooksd)))
n_influential <- sum(cooksd > 4 / n)

shapiro_p <- shapiro.test(residuals(model))$p.value

png('plot.png')
plot(fitted(model), residuals(model),
     xlab = "Fitted values", ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, lty = 2, col = "red")
lines(lowess(fitted(model), residuals(model)), col = "blue")
dev.off()

print(rse)
print(infl_idx)
print(n_influential)
print(shapiro_p)
