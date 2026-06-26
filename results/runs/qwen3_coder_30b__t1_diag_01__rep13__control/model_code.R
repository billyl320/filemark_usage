# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))

# Store the residual standard error (sigma) in 'rse'
rse <- summary(model)$sigma

# Store the index of the most influential observation (by Cook's distance) in 'infl_idx'
cook_distances <- cooks.distance(model)
infl_idx <- which.max(cook_distances)

# Store in 'n_influential' the number of points with Cook's distance > 4/n
n <- nrow(d)
n_influential <- sum(cook_distances > 4/n)

# Store the Shapiro-Wilk p-value of the residuals in 'shapiro_p'
shapiro_p <- shapiro.test(residuals(model))$p.value

# Make a base-R residuals-vs-fitted plot saved to plot.png
png('plot.png')
plot(fitted(model), residuals(model), main="Residuals vs Fitted", xlab="Fitted values", ylab="Residuals")
abline(h=0, col="red")
dev.off()
