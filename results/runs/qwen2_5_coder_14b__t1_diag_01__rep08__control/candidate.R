# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))

# Store the residual standard error (sigma) in 'rse'
rse <- summary(model)$sigma

# Calculate Cook's distance for each observation
cooks_dist <- cooks.distance(model)

# Store the index of the most influential observation (by Cook's distance) in 'infl_idx'
infl_idx <- which.max(cooks_dist)

# Store in 'n_influential' the number of points with Cook's distance > 4/n
n_influential <- sum(cooks_dist > 4/nrow(d))

# Perform Shapiro-Wilk test on residuals and store the p-value in 'shapiro_p'
shapiro_test <- shapiro.test(residuals(model))
shapiro_p <- shapiro_test$p.value

# Make a base-R residuals-vs-fitted plot saved to plot.png
png('plot.png')
plot(fitted(model), residuals(model), main="Residuals vs Fitted", xlab="Fitted values", ylab="Residuals")
abline(h=0, col="red")
dev.off()
