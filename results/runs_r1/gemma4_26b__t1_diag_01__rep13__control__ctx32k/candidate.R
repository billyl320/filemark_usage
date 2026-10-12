# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

# 1. Store the residual standard error (sigma) in 'rse'.
rse <- summary(model)$sigma

# 2. Store the index of the most influential observation (by Cook's distance) in 'infl_idx'.
cooks_d <- cooks.distance(model)
infl_idx <- which.max(cooks_d)

# 3. Store in 'n_influential' the number of points with Cook's distance > 4/n.
n <- nrow(d)
n_influential <- sum(cooks_d > (4/n))

# 4. Store the Shapiro-Wilk p-value of the residuals in 'shapiro_p'.
shapiro_p <- shapiro.test(residuals(model))$p.value

# 5. Make a base-R residuals-vs-fitted plot saved to plot.png.
png('plot.png')
plot(model$fitted.values, residuals(model), xlab = "Fitted Values", ylab = "Residuals")
abline(h = 0, col = "red")
dev.off()
